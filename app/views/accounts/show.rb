# frozen_string_literal: true

module Views
  module Accounts
    class Show < Views::Base
      def initialize(user:)
        super()
        @user = user
      end

      def view_template
        div class: "space-y-8" do
          div class: "flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between" do
            div do
              p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                text "Account"
              end
              h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
                text "My account"
              end
              p class: "mt-2 text-sm text-[var(--ha-muted)]" do
                text "Keep your profile details up to date."
              end
            end
            div class: "flex flex-wrap gap-2" do
              link_to "Edit account", edit_account_path, class: "ha-button ha-button-secondary"
              button_to "Delete account", account_path,
                        method: :delete,
                        class: "ha-button ha-button-danger",
                        form: { class: "inline-flex" },
                        data: { turbo_confirm: "Delete your account permanently?" }
            end
          end

          if notice.present?
            p class: "ha-card border border-emerald-200 bg-emerald-50/80 px-4 py-3 text-sm font-medium text-emerald-700 dark:border-emerald-500/30 dark:bg-emerald-500/10 dark:text-emerald-200",
              id: "notice" do
              text notice
            end
          end

          render Views::Accounts::Details.new(user: @user)
        end
      end
    end
  end
end
