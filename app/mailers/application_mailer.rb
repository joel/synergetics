# frozen_string_literal: true

class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch("NOTIF_MAIL_FROM", "synergetics@joelazemar.com")
  layout "mailer"
end
