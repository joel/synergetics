# frozen_string_literal: true

module Views
  module Rodauth
    class WebauthnRemove < Views::Base
      def view_template
        div class: "space-y-8" do
          div class: "ha-card p-8" do
            p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
              text "Security"
            end
            h1 class: "mt-2 text-3xl font-semibold tracking-tight sm:text-4xl" do
              text "Manage passkeys"
            end
            p class: "mt-3 text-sm text-[var(--ha-muted)]" do
              text "Remove a passkey that you no longer use."
            end
          end

          render Views::Rodauth::Flash.new

          div class: "ha-card p-6 space-y-6" do
            form_with url: rodauth.webauthn_remove_path,
                      method: :post,
                      id: "webauthn-remove-form",
                      data: { turbo: false },
                      class: "space-y-6" do |form|
              raw_html rodauth.webauthn_remove_additional_form_tags

              remove_error = rodauth.field_error(rodauth.webauthn_remove_param)

              div class: "flex flex-col gap-3" do
                rodauth.account_webauthn_usage.each do |id, last_use|
                  formatted_use = last_use.is_a?(Time) ? last_use.strftime(rodauth.strftime_format) : last_use

                  label for: "webauthn-remove-#{id}",
                        class: "flex items-center gap-3 rounded-xl border border-[var(--ha-border)] bg-[var(--ha-surface-muted)] px-3 py-2 text-sm text-[var(--ha-text)]" do
                    form.radio_button(
                      rodauth.webauthn_remove_param,
                      id,
                      id: "webauthn-remove-#{id}",
                      class: "h-4 w-4",
                      aria: (remove_error ? { invalid: true, describedby: "webauthn_remove_error_message" } : nil)
                    )
                    span do
                      text "Last used: #{formatted_use}"
                    end
                  end
                end
              end

              if remove_error
                span class: "block text-xs text-red-500", id: "webauthn_remove_error_message" do
                  text remove_error
                end
              end

              form.submit(rodauth.webauthn_remove_button, class: "ha-button ha-button-danger w-full")
            end
          end
        end
      end
    end
  end
end
