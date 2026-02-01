require "rails_helper"

RSpec.describe "users/new" do
  let(:user) { User.new(name: "MyString", email: "new-user@example.com") }

  before do
    controller.define_singleton_method(:current_user) { User.new(roles: [:admin]) }
  end

  it "renders new user form" do
    render Views::Users::New.new(user: user)

    assert_select "form[action=?][method=?]", users_path, "post" do
      assert_select "input[name=?]", "user[name]"
      assert_select "input[name=?]", "user[email]"
      assert_select "input[name=?]", "user[roles][]"
    end
  end
end
