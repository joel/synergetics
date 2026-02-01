# frozen_string_literal: true

module Views
  module Rodauth
    class LoginForm < Views::Base
      def view_template
        form_with url: rodauth.login_path, method: :post, data: { turbo: false }, class: "space-y-6" do |form|
          raw_html rodauth.login_additional_form_tags

          if rodauth.skip_login_field_on_login?
            div do
              form.label("login", rodauth.login_label, class: "text-sm font-semibold text-[var(--ha-muted)]")
              form.email_field(rodauth.login_param, value: params[rodauth.login_param], id: "login", readonly: true, class: "ha-input mt-2 opacity-80")
            end
          else
            login_error = rodauth.field_error(rodauth.login_param)

            div do
              form.label("login", rodauth.login_label, class: "text-sm font-semibold text-[var(--ha-muted)]")
              form.email_field(
                rodauth.login_param,
                value: params[rodauth.login_param],
                id: "login",
                autocomplete: rodauth.login_field_autocomplete_value,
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

          unless rodauth.skip_password_field_on_login?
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
          end

          form.submit(rodauth.login_button, class: "ha-button ha-button-primary w-full")
        end
      end
    end
  end
end
