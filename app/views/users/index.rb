# frozen_string_literal: true

module Views
  module Users
    class Index < Views::Base
      def initialize(users:)
        super()
        @users = users
      end

      def view_template
        div class: "space-y-8" do
          div class: "flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between" do
            div do
              div class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                text "Directory"
              end
              h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
                text "Users"
              end
              div class: "mt-2 text-sm text-[var(--ha-muted)]" do
                text "Manage the people connected to your posts."
              end
            end
            div class: "flex flex-wrap items-center gap-2" do
              link_to "New user", new_user_path, class: "ha-button ha-button-primary" if allowed_to?(:new?, ::User)
            end
          end

          if notice.present?
            div class: "ha-card border border-emerald-200 bg-emerald-50/80 px-4 py-3 text-sm font-medium text-emerald-700 dark:border-emerald-500/30 dark:bg-emerald-500/10 dark:text-emerald-200",
                id: "notice" do
              text notice
            end
          end

          div id: "users", class: "grid gap-4" do
            @users.each do |user|
              render Views::Users::User.new(user: user)
            end
          end
        end
      end
    end
  end
end
