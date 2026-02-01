# frozen_string_literal: true

module Views
  module Posts
    class Post < Views::Base
      def initialize(post:)
        super()
        @post = post
      end

      def view_template
        div id: dom_id(@post), class: "post-card ha-card p-6" do
          div class: "flex flex-wrap items-start justify-between gap-4" do
            div do
              p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
                text "Post"
              end
              h3 class: "mt-2 text-lg font-semibold text-[var(--ha-text)]" do
                text @post.title
              end
            end
            span class: "rounded-full border border-[var(--ha-border)] bg-[var(--ha-surface-muted)] px-3 py-1 text-xs font-medium text-[var(--ha-muted)]" do
              text "##{@post.id}"
            end
          end

          p class: "mt-4 text-sm leading-relaxed text-[var(--ha-text)] opacity-80" do
            text @post.body
          end

          div class: "mt-4 flex items-center gap-2 text-xs text-[var(--ha-muted)]" do
            span class: "rounded-full bg-[var(--ha-surface-muted)] px-2 py-1" do
              text "Author"
            end
            span class: "font-semibold text-[var(--ha-text)]" do
              text @post.user.name
            end
          end

          return if action_name == "show"

          div class: "mt-5 flex flex-wrap gap-2" do
            link_to "View", @post, class: "ha-button ha-button-secondary"
            link_to "Edit", edit_post_path(@post), class: "ha-button ha-button-secondary" if allowed_to?(:edit?, @post)
          end
        end
      end
    end
  end
end
