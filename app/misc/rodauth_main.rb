# frozen_string_literal: true

require "sequel/core"

class RodauthMain < Rodauth::Rails::Auth
  unless BuildTasks.assets_precompile?
    configure do
      enable :create_account, :verify_account, :login, :logout,
             :email_auth, :webauthn, :webauthn_login

      db Sequel.postgres(extensions: :activerecord_connection, keep_reference: false)

      accounts_table :users
      verify_account_table :user_verification_keys
      email_auth_table :user_email_auth_keys
      webauthn_keys_table :user_webauthn_keys
      webauthn_user_ids_table :user_webauthn_user_ids
      webauthn_keys_account_id_column :user_id

      rails_controller { RodauthController }
      title_instance_variable :@page_title

      account_status_column :status
      login_param "email"
      login_label "Email"
      login_confirm_param "email-confirm"

      create_account_set_password? false
      verify_account_set_password? false
      require_login_confirmation? false
      require_password_confirmation? false
      require_bcrypt? false

      auth_class_eval do
        def get_password_hash
          nil
        end

        def before_create_account
          super
          timestamp = Time.current
          account[:created_at] ||= timestamp
          account[:updated_at] ||= timestamp
        end

        def verify_account_view
          return super if verify_account_set_password? || !account

          transaction do
            before_verify_account
            verify_account
            clear_tokens(:verify_account)
            after_verify_account
          end

          autologin_session("verify_account") if verify_account_autologin?
          remove_session_value(verify_account_session_key)
          verify_account_response
        end

        def view(page, title)
          set_title(title)
          rails_controller_instance.content_type = Mime[:html].to_s

          if (view = phlex_view_for(page))
            rails_render(renderable: view, layout: true, formats: :html)
          else
            super
          end
        end

        def render(page)
          if (view = phlex_view_for(page))
            rails_render(renderable: view, layout: false)
          else
            super
          end
        end

        private

        def phlex_view_for(page)
          page_name = page.to_s.tr("-", "_")
          class_name = page_name.split("_").map(&:capitalize).join

          Views::Rodauth.const_get(class_name).new
        rescue NameError
          nil
        end
      end

      email_from do
        ENV.fetch("RODAUTH_FROM", ENV.fetch("NOTIF_MAIL_FROM", "synergetics@joelazemar.com"))
      end

      create_verify_account_email do
        RodauthMailer.verify_account(self.class.configuration_name, account_id, verify_account_key_value)
      end

      create_email_auth_email do
        RodauthMailer.email_auth(self.class.configuration_name, account_id, email_auth_key_value)
      end

      send_email do |email|
        db.after_commit { email.deliver_later }
      end

      webauthn_origin { ENV.fetch("WEBAUTHN_ORIGIN", base_url) }
      webauthn_rp_id do
        ENV.fetch("WEBAUTHN_RP_ID", webauthn_origin.sub(%r{\Ahttps?://}, "").sub(/:\d+\z/, ""))
      end
      webauthn_rp_name { ENV.fetch("WEBAUTHN_RP_NAME", "Synergetics") }
      webauthn_user_verification "preferred"

      logout_redirect "/"
      verify_account_redirect { login_redirect }
    end
  end
end
