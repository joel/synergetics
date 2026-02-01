# frozen_string_literal: true

module Views
  module Rodauth
    class LoginFormFooter < Views::Base
      def view_template
        return if rodauth.login_form_footer_links.empty?

        div class: "mt-4 border-t border-[var(--ha-border)] pt-4" do
          p class: "text-xs font-semibold uppercase tracking-[0.2em] text-[var(--ha-muted)]" do
            text "More options"
          end
          div class: "mt-2 flex flex-wrap gap-3 text-sm text-[var(--ha-muted)]" do
            rodauth.login_form_footer_links.sort.each do |_, link, text_value|
              link_to text_value, link, class: "text-[var(--ha-text)] hover:underline"
            end
          end
        end
      end
    end
  end
end
