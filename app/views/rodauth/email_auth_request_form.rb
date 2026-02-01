# frozen_string_literal: true

module Views
  module Rodauth
    class EmailAuthRequestForm < Views::Base
      def view_template
        div class: "ha-card p-6 space-y-6" do
          div do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Email link"
            end
            h2 class: "mt-2 text-lg font-semibold" do
              text "Send a sign-in link"
            end
            p class: "mt-2 text-sm text-[var(--ha-muted)]" do
              text "Receive a one-time link to finish signing in."
            end
          end

          form_with url: rodauth.email_auth_request_path, method: :post, data: { turbo: false }, class: "space-y-6" do |form|
            raw_html rodauth.email_auth_request_additional_form_tags
            form.hidden_field(rodauth.login_param, value: params[rodauth.login_param])
            form.submit(rodauth.email_auth_request_button, class: "ha-button ha-button-primary w-full")
          end
        end
      end
    end
  end
end
