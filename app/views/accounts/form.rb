# frozen_string_literal: true

module Views
  module Accounts
    class Form < Views::Base
      def initialize(user:)
        super()
        @user = user
      end

      def view_template
        form_with model: @user, url: account_path, class: "space-y-6" do |form|
          if @user.errors.any?
            div id: "error_explanation",
                class: "ha-card border border-red-200 bg-red-50/80 px-4 py-3 text-sm text-red-700 dark:border-red-500/30 dark:bg-red-500/10 dark:text-red-200" do
              h2 class: "font-semibold" do
                text "#{pluralize(@user.errors.count, "error")} prohibited this account from being saved:"
              end

              ul class: "mt-2 list-disc space-y-1 pl-5" do
                @user.errors.each do |error|
                  li do
                    text error.full_message
                  end
                end
              end
            end
          end

          div do
            form.label(:name, class: "text-sm font-semibold text-[var(--ha-muted)]")
            form.text_field(:name, class: "ha-input mt-2")
          end

          div class: "flex flex-wrap gap-2" do
            form.submit("Save changes", class: "ha-button ha-button-primary")
          end
        end
      end
    end
  end
end
