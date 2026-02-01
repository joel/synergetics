# frozen_string_literal: true

module Views
  module Posts
    class Form < Views::Base
      def initialize(post:)
        super()
        @post = post
      end

      def view_template
        form_with model: @post, class: "space-y-6" do |form|
          if @post.errors.any?
            div id: "error_explanation",
                class: "ha-card border border-red-200 bg-red-50/80 px-4 py-3 text-sm text-red-700 dark:border-red-500/30 dark:bg-red-500/10 dark:text-red-200" do
              h2 class: "font-semibold" do
                text "#{pluralize(@post.errors.count, "error")} prohibited this post from being saved:"
              end

              ul class: "mt-2 list-disc space-y-1 pl-5" do
                @post.errors.each do |error|
                  li do
                    text error.full_message
                  end
                end
              end
            end
          end

          div do
            form.label(:title, class: "text-sm font-semibold text-[var(--ha-muted)]")
            form.text_field(:title, class: "ha-input mt-2")
          end

          div do
            form.label(:body, class: "text-sm font-semibold text-[var(--ha-muted)]")
            form.textarea(:body, rows: 6, class: "ha-input mt-2")
          end

          div class: "flex flex-wrap gap-2" do
            form.submit(class: "ha-button ha-button-primary")
          end
        end
      end
    end
  end
end
