# frozen_string_literal: true

module Views
  module RodauthMailer
    class VerifyAccountText < Views::Base
      def initialize(rodauth:)
        super()
        @rodauth = rodauth
      end

      def view_template
        plain <<~TEXT
          Someone has created an account with this email address. If you did not create
          this account, please ignore this message. If you created this account, please go to
          #{@rodauth.verify_account_email_link}
          to verify the account.
        TEXT
      end
    end
  end
end
