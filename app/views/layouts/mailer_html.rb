# frozen_string_literal: true

module Views
  module Layouts
    class MailerHtml < Views::Base
      include Phlex::Rails::Layout

      def view_template(&)
        doctype
        html do
          head do
            meta http_equiv: "Content-Type", content: "text/html; charset=utf-8"
            style do
              text "/* Email styles need to be inline */"
            end
          end

          body(&)
        end
      end
    end
  end
end
