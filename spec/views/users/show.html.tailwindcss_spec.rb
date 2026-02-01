require "rails_helper"

RSpec.describe "users/show" do
  let(:user) do
    User.create!(
      name: "Name",
      email: "show-user@example.com"
    )
  end

  before do
    controller.define_singleton_method(:current_user) { User.new(roles: [:admin]) }
  end

  it "renders attributes in <p>" do
    render Views::Users::Show.new(user: user)
    expect(rendered).to match(/Name/)
  end
end
