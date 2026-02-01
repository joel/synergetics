# frozen_string_literal: true

module Views
  module RodauthMailer
    class EmailAuthText < Views::Base
      def initialize(rodauth:)
        super()
        @rodauth = rodauth
      end

      def view_template
        plain <<~TEXT
          Someone has requested a login link for the account with this email address.
          If you did not request a login link, please ignore this message. If you requested
          it, please go to
          #{@rodauth.email_auth_email_link}
          to log in to this account.
        TEXT
      end
    end
  end
end
