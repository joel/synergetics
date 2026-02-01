# frozen_string_literal: true

module Views
  module Rodauth
    class WebauthnAuth < Views::Base
      def view_template
        cred = rodauth.webauthn_credential_options_for_get

        div class: "ha-card p-6 space-y-6" do
          div do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Passkey"
            end
            h2 class: "mt-2 text-lg font-semibold" do
              text "Use a passkey"
            end
            p class: "mt-2 text-sm text-[var(--ha-muted)]" do
              text "Authenticate with your device for a passwordless sign-in."
            end
          end

          form_with url: rodauth.webauthn_auth_form_path,
                    method: :post,
                    id: "webauthn-auth-form",
                    data: { credential_options: cred.as_json.to_json, turbo: false },
                    class: "space-y-6" do |form|
            raw_html rodauth.webauthn_auth_additional_form_tags
            form.hidden_field(rodauth.webauthn_auth_challenge_param, value: cred.challenge)
            form.hidden_field(rodauth.webauthn_auth_challenge_hmac_param, value: rodauth.compute_hmac(cred.challenge))
            form.text_field(rodauth.webauthn_auth_param, value: "", id: "webauthn-auth", class: "hidden", aria: { hidden: "true" })
            div id: "webauthn-auth-button" do
              form.submit(rodauth.webauthn_auth_button, class: "ha-button ha-button-primary w-full")
            end
          end
        end

        javascript_include_tag rodauth.webauthn_auth_js_path, extname: false
      end
    end
  end
end
