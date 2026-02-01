# frozen_string_literal: true

module Views
  module Users
    class Form < Views::Base
      def initialize(user:)
        super()
        @user = user
      end

      def view_template
        form_with model: @user, class: "space-y-6" do |form|
          if @user.errors.any?
            div id: "error_explanation",
                class: "ha-card border border-red-200 bg-red-50/80 px-4 py-3 text-sm text-red-700 dark:border-red-500/30 dark:bg-red-500/10 dark:text-red-200" do
              h2 class: "font-semibold" do
                text "#{pluralize(@user.errors.count, "error")} prohibited this user from being saved:"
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

          div do
            form.label(:email, class: "text-sm font-semibold text-[var(--ha-muted)]")
            form.email_field(:email, class: "ha-input mt-2", autocomplete: "email")
          end

          div do
            span class: "text-sm font-semibold text-[var(--ha-muted)]" do
              text "Roles"
            end
            div class: "mt-3 grid gap-2 sm:grid-cols-2" do
              ::User.roles_config.each do |role|
                label class: "flex items-center gap-2 rounded-xl border border-[var(--ha-border)] bg-[var(--ha-surface)] px-3 py-2 text-sm text-[var(--ha-text)]" do
                  form.check_box(:roles,
                                 { multiple: true, include_hidden: false, class: "h-4 w-4 rounded border-[var(--ha-border)] text-[var(--ha-accent)] focus:ring-2 focus:ring-[var(--ha-accent)]" }, role.to_s, nil)
                  span class: "capitalize" do
                    text role.to_s.tr("_", " ")
                  end
                end
              end
            end
          end

          div class: "flex flex-wrap gap-2" do
            form.submit(class: "ha-button ha-button-primary")
          end
        end
      end
    end
  end
end
