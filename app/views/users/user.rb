# frozen_string_literal: true

module Views
  module Users
    class User < Views::Base
      def initialize(user:)
        super()
        @user = user
      end

      def view_template
        div id: dom_id(@user), class: "ha-card p-6" do
          div class: "flex items-start justify-between gap-4" do
            div do
              p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                text "User"
              end
              p class: "mt-2 text-lg font-semibold text-[var(--ha-text)]" do
                text @user.name
              end
              div class: "mt-3 flex items-center gap-2 text-xs text-[var(--ha-muted)]" do
                span class: "rounded-full bg-[var(--ha-surface-muted)] px-2 py-1" do
                  text "Email"
                end
                span class: "font-semibold text-[var(--ha-text)]" do
                  text @user.email
                end
              end
            end
            span class: "rounded-full border border-[var(--ha-border)] bg-[var(--ha-surface-muted)] px-3 py-1 text-xs font-medium text-[var(--ha-muted)]" do
              text "##{@user.id}"
            end
          end

          return if action_name == "show"

          div class: "mt-5 flex flex-wrap gap-2" do
            link_to "View", @user, class: "ha-button ha-button-secondary"
            link_to "Edit", edit_user_path(@user), class: "ha-button ha-button-secondary" if allowed_to?(:edit?, @user)
          end
        end
      end
    end
  end
end
