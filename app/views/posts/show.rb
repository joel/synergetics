# frozen_string_literal: true

module Views
  module Posts
    class Show < Views::Base
      def initialize(post:)
        super()
        @post = post
      end

      def view_template
        div class: "space-y-8" do
          div class: "flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between" do
            div do
              p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                text "Posts"
              end
              h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
                text "Post details"
              end
              p class: "mt-2 text-sm text-[var(--ha-muted)]" do
                text "Review the post, then make changes or remove it."
              end
            end
            div class: "flex flex-wrap gap-2" do
              link_to "Edit post", edit_post_path(@post), class: "ha-button ha-button-secondary" if allowed_to?(:edit?, @post)
              if allowed_to?(:destroy?, @post)
                button_to "Delete", post_path(@post), method: :delete, class: "ha-button ha-button-danger", form: { class: "inline-flex" }
              end
              link_to "Back to posts", posts_path, class: "ha-button ha-button-secondary"
            end
          end

          if notice.present?
            p class: "ha-card border border-emerald-200 bg-emerald-50/80 px-4 py-3 text-sm font-medium text-emerald-700 dark:border-emerald-500/30 dark:bg-emerald-500/10 dark:text-emerald-200",
              id: "notice" do
              text notice
            end
          end

          render Views::Posts::Post.new(post: @post)
        end
      end
    end
  end
end
