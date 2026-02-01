require "rails_helper"

RSpec.describe "posts/show" do
  let(:post) { create(:post, title: "Title", body: "MyText") }

  before do
    controller.define_singleton_method(:current_user) { nil }
  end

  it "renders attributes in <p>" do
    render Views::Posts::Show.new(post: post)
    expect(rendered).to match(/Title/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(//)
  end
end
