require 'rails_helper'

RSpec.describe "comments/edit", type: :view do
  let(:comment) {
    Comment.create!(
      content: "MyText",
      article: nil,
      user: nil,
      parent_comment: nil,
      status: "MyString"
    )
  }

  before(:each) do
    assign(:comment, comment)
  end

  it "renders the edit comment form" do
    render

    assert_select "form[action=?][method=?]", comment_path(comment), "post" do

      assert_select "textarea[name=?]", "comment[content]"

      assert_select "input[name=?]", "comment[article_id]"

      assert_select "input[name=?]", "comment[user_id]"

      assert_select "input[name=?]", "comment[parent_comment_id]"

      assert_select "input[name=?]", "comment[status]"
    end
  end
end
