# frozen_string_literal: true

module Views
  module Rodauth
    class Login < Views::Base
      def view_template
        div class: "space-y-8" do
          div class: "ha-card p-8" do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Access"
            end
            h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
              text "Sign in"
            end
            p class: "mt-3 text-sm text-[var(--ha-muted)]" do
              text "Enter your email to choose a passkey or request a sign-in link."
            end
          end

          render Views::Rodauth::Flash.new

          div class: "ha-card p-6 space-y-6" do
            div do
              p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                text "Email"
              end
              h2 class: "mt-2 text-lg font-semibold" do
                text "Continue with email"
              end
              p class: "mt-2 text-sm text-[var(--ha-muted)]" do
                text "We use your email to find available sign-in methods."
              end
            end

            render Views::Rodauth::LoginForm.new
            render Views::Rodauth::LoginFormFooter.new
          end
        end
      end
    end
  end
end
