# frozen_string_literal: true

require "cgi"
require "securerandom"

module SystemAuthHelpers
  def sign_up_and_login(email: nil)
    email ||= "user-#{SecureRandom.hex(4)}@example.com"
    visit "/create-account"
    fill_in "Email", with: email
    click_on "Create Account"
    expect(page).to have_current_path("/", ignore_query: true)

    visit "/test/login?email=#{CGI.escape(email)}"
  end
end

RSpec.configure do |config|
  config.include SystemAuthHelpers, type: :system
end
