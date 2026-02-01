# frozen_string_literal: true

module Views
  module Rodauth
    class Logout < Views::Base
      def view_template
        div class: "space-y-8" do
          div class: "ha-card p-8" do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Account"
            end
            h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
              text "Sign out"
            end
            p class: "mt-3 text-sm text-[var(--ha-muted)]" do
              text "Confirm to end this session."
            end
          end

          render Views::Rodauth::Flash.new

          div class: "ha-card p-6" do
            form_with url: rodauth.logout_path, method: :post, data: { turbo: false }, class: "space-y-6" do |form|
              raw_html rodauth.logout_additional_form_tags

              if rodauth.features.include?(:active_sessions)
                label for: "global-logout", class: "flex items-center gap-3 text-sm text-[var(--ha-muted)]" do
                  form.check_box(rodauth.global_logout_param, id: "global-logout", class: "h-4 w-4", include_hidden: false)
                  span do
                    text rodauth.global_logout_label
                  end
                end
              end

              form.submit(rodauth.logout_button, class: "ha-button ha-button-danger w-full")
            end
          end
        end
      end
    end
  end
end
