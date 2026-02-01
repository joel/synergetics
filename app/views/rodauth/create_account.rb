# frozen_string_literal: true

module Views
  module Rodauth
    class CreateAccount < Views::Base
      def view_template
        div class: "space-y-8" do
          div class: "ha-card p-8" do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Access"
            end
            h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
              text "Create account"
            end
            p class: "mt-3 text-sm text-[var(--ha-muted)]" do
              text "Sign up with your email and we will verify it before you log in."
            end
          end

          render Views::Rodauth::Flash.new

          div class: "ha-card p-6" do
            form_with url: rodauth.create_account_path, method: :post, data: { turbo: false }, class: "space-y-6" do |form|
              raw_html rodauth.create_account_additional_form_tags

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

              if rodauth.require_login_confirmation?
                login_confirm_error = rodauth.field_error(rodauth.login_confirm_param)

                div do
                  form.label("login-confirm", rodauth.login_confirm_label, class: "text-sm font-semibold text-[var(--ha-muted)]")
                  form.email_field(
                    rodauth.login_confirm_param,
                    value: params[rodauth.login_confirm_param],
                    id: "login-confirm",
                    autocomplete: "email",
                    required: true,
                    class: "ha-input mt-2",
                    aria: (login_confirm_error ? { invalid: true, describedby: "login-confirm_error_message" } : nil)
                  )
                  if login_confirm_error
                    span class: "mt-1 block text-xs text-red-500", id: "login-confirm_error_message" do
                      text login_confirm_error
                    end
                  end
                end
              end

              if rodauth.create_account_set_password?
                password_error = rodauth.field_error(rodauth.password_param)

                div do
                  form.label("password", rodauth.password_label, class: "text-sm font-semibold text-[var(--ha-muted)]")
                  form.password_field(
                    rodauth.password_param,
                    value: "",
                    id: "password",
                    autocomplete: rodauth.password_field_autocomplete_value,
                    required: true,
                    class: "ha-input mt-2",
                    aria: (password_error ? { invalid: true, describedby: "password_error_message" } : nil)
                  )
                  if password_error
                    span class: "mt-1 block text-xs text-red-500", id: "password_error_message" do
                      text password_error
                    end
                  end
                end

                if rodauth.require_password_confirmation?
                  password_confirm_error = rodauth.field_error(rodauth.password_confirm_param)

                  div do
                    form.label("password-confirm", rodauth.password_confirm_label, class: "text-sm font-semibold text-[var(--ha-muted)]")
                    form.password_field(
                      rodauth.password_confirm_param,
                      value: "",
                      id: "password-confirm",
                      autocomplete: "new-password",
                      required: true,
                      class: "ha-input mt-2",
                      aria: (password_confirm_error ? { invalid: true, describedby: "password-confirm_error_message" } : nil)
                    )
                    if password_confirm_error
                      span class: "mt-1 block text-xs text-red-500", id: "password-confirm_error_message" do
                        text password_confirm_error
                      end
                    end
                  end
                end
              end

              form.submit(rodauth.create_account_button, class: "ha-button ha-button-primary w-full")
            end
          end
        end
      end
    end
  end
end
