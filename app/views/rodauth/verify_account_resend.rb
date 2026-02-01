# frozen_string_literal: true

module Views
  module Rodauth
    class VerifyAccountResend < Views::Base
      def view_template
        div class: "space-y-8" do
          div class: "ha-card p-8" do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Verify"
            end
            h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
              text "Resend verification"
            end
            p class: "mt-3 text-sm text-[var(--ha-muted)]" do
              text "Need a fresh verification email? We'll send another link."
            end
          end

          render Views::Rodauth::Flash.new

          div class: "ha-card p-6" do
            form_with url: rodauth.verify_account_resend_path, method: :post, data: { turbo: false }, class: "space-y-6" do |form|
              raw_html rodauth.verify_account_resend_additional_form_tags

              div class: "text-sm text-[var(--ha-muted)]" do
                raw_html rodauth.verify_account_resend_explanatory_text
              end

              if params[rodauth.login_param]
                form.hidden_field(rodauth.login_param, value: params[rodauth.login_param])
              else
                login_error = rodauth.field_error(rodauth.login_param)

                div do
                  form.label("login", rodauth.login_label, class: "text-sm font-semibold text-[var(--ha-muted)]")
                  form.email_field(
                    rodauth.login_param,
                    value: params[rodauth.login_param],
                    id: "login",
                    autocomplete: "email",
                    required: true,
                    class: "ha-input mt-2",
                    aria: (login_error ? { invalid: true, describedby: "login_error_message" } : nil)
                  )
                  if login_error
                    span class: "mt-1 block text-xs text-red-500", id: "login_error_message" do
                      text login_error
                    end
                  end
                end
              end

              form.submit(rodauth.verify_account_resend_button, class: "ha-button ha-button-primary w-full")
            end
          end
        end
      end
    end
  end
end
