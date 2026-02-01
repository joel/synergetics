# frozen_string_literal: true

module Views
  module Posts
    class Index < Views::Base
      def initialize(posts:)
        super()
        @posts = posts
      end

      def view_template
        div class: "space-y-8" do
          div class: "flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between" do
            div do
              p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                text "Content"
              end
              h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
                text "Posts"
              end
              p class: "mt-2 text-sm text-[var(--ha-muted)]" do
                text "Keep updates organized and visible for the whole team."
              end
            end
            div class: "flex flex-wrap items-center gap-2" do
              link_to "New post", new_post_path, class: "ha-button ha-button-primary" if allowed_to?(:new?, ::Post)
            end
          end

          if notice.present?
            p class: "ha-card border border-emerald-200 bg-emerald-50/80 px-4 py-3 text-sm font-medium text-emerald-700 dark:border-emerald-500/30 dark:bg-emerald-500/10 dark:text-emerald-200",
              id: "notice" do
              text notice
            end
          end

          div id: "posts", class: "grid gap-4" do
            @posts.each do |post|
              render Views::Posts::Post.new(post: post)
            end
          end
        end
      end
    end
  end
end
