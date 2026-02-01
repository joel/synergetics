# frozen_string_literal: true

module Views
  module Rodauth
    class EmailAuth < Views::Base
      def view_template
        div class: "space-y-8" do
          div class: "ha-card p-8" do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Email link"
            end
            h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
              text "Finish signing in"
            end
            p class: "mt-3 text-sm text-[var(--ha-muted)]" do
              text "Confirm your sign-in to continue."
            end
          end

          render Views::Rodauth::Flash.new

          div class: "ha-card p-6" do
            form_with url: rodauth.email_auth_path, method: :post, data: { turbo: false } do |form|
              raw_html rodauth.email_auth_additional_form_tags
              form.submit(rodauth.login_button, class: "ha-button ha-button-primary w-full")
            end
          end
        end
      end
    end
  end
end
