require "rails_helper"

RSpec.describe "posts/edit" do
  let(:post) do
    create(:post)
  end

  let!(:user) { create(:user) }

  it "renders the edit post form" do
    render Views::Posts::Edit.new(post: post)

    assert_select "form[action=?][method=?]", post_path(post), "post" do
      assert_select "input[name=?]", "post[title]"

      assert_select "textarea[name=?]", "post[body]"
    end
  end
end
