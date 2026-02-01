# frozen_string_literal: true

module Views
  module Layouts
    class MailerText < Views::Base
      include Phlex::Rails::Layout

      def view_template
        yield
      end
    end
  end
end
