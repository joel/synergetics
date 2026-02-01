require "rails_helper"

RSpec.describe "posts/new" do
  let(:post) { Post.new(title: "MyString", body: "MyText") }

  it "renders new post form" do
    render Views::Posts::New.new(post: post)

    assert_select "form[action=?][method=?]", posts_path, "post" do
      assert_select "input[name=?]", "post[title]"

      assert_select "textarea[name=?]", "post[body]"
    end
  end
end
