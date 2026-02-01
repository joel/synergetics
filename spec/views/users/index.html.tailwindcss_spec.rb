require "rails_helper"

RSpec.describe "users/index" do
  let!(:users) do
    [
      User.create!(
        name: "Name",
        email: "user-one@example.com"
      ),
      User.create!(
        name: "Name",
        email: "user-two@example.com"
      )
    ]
  end

  before do
    controller.define_singleton_method(:current_user) { User.new(roles: [:admin]) }
  end

  it "renders a list of users" do
    render Views::Users::Index.new(users: users)
    cell_selector = "div>p"
    assert_select cell_selector, text: Regexp.new("Name"), count: 2
  end
end
