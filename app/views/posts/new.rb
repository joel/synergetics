# frozen_string_literal: true

module Views
  module Posts
    class New < Views::Base
      def initialize(post:)
        super()
        @post = post
      end

      def view_template
        div class: "space-y-6" do
          div do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Posts"
            end
            h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
              text "New post"
            end
            p class: "mt-2 text-sm text-[var(--ha-muted)]" do
              text "Draft a new update and assign it to a user."
            end
          end

          div class: "ha-card p-6" do
            render Views::Posts::Form.new(post: @post)
          end

          div class: "flex flex-wrap gap-2" do
            link_to "Back to posts", posts_path, class: "ha-button ha-button-secondary"
          end
        end
      end
    end
  end
end
