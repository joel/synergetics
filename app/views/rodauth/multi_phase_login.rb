# frozen_string_literal: true

module Views
  module Rodauth
    class MultiPhaseLogin < Views::Base
      def view_template
        login_value = params[rodauth.login_param]

        div class: "space-y-8" do
          div class: "ha-card p-8" do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Access"
            end
            h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
              text "Choose a sign-in method"
            end
            p class: "mt-3 text-sm text-[var(--ha-muted)]" do
              text "Continue for "
              span class: "font-semibold text-[var(--ha-text)]" do
                text login_value
              end
              text "."
            end
          end

          render Views::Rodauth::Flash.new

          div class: "grid gap-4 md:grid-cols-2" do
            raw_html rodauth.render_multi_phase_login_forms
          end

          div class: "ha-card p-6 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between" do
            p class: "text-sm text-[var(--ha-muted)]" do
              text "Need to use a different email?"
            end
            link_to "Start over", rodauth.login_path, class: "ha-button ha-button-secondary"
          end
        end
      end
    end
  end
end
