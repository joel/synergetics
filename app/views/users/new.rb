# frozen_string_literal: true

module Views
  module Users
    class New < Views::Base
      def initialize(user:)
        super()
        @user = user
      end

      def view_template
        div class: "space-y-6" do
          div do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Users"
            end
            h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
              text "New user"
            end
            p class: "mt-2 text-sm text-[var(--ha-muted)]" do
              text "Add someone who can own posts."
            end
          end

          div class: "ha-card p-6" do
            render Views::Users::Form.new(user: @user)
          end

          div class: "flex flex-wrap gap-2" do
            link_to "Back to users", users_path, class: "ha-button ha-button-secondary"
          end
        end
      end
    end
  end
end
