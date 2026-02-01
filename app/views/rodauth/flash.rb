# frozen_string_literal: true

module Views
  module Rodauth
    class Flash < Views::Base
      def view_template
        if flash[:notice].present?
          div class: "ha-card border border-emerald-200 bg-emerald-50/80 px-4 py-3 text-sm font-medium text-emerald-700 dark:border-emerald-500/30 dark:bg-emerald-500/10 dark:text-emerald-200" do
            text flash[:notice]
          end
        end

        return if flash[:alert].blank?

        div class: "ha-card border border-red-200 bg-red-50/80 px-4 py-3 text-sm font-medium text-red-700 dark:border-red-500/30 dark:bg-red-500/10 dark:text-red-200" do
          text flash[:alert]
        end
      end
    end
  end
end
