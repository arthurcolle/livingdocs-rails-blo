require 'rails_helper'

RSpec.describe "articles/new", type: :view do
  before(:each) do
    assign(:article, Article.new(
      title: "MyString",
      slug: "MyString",
      content: "MyText",
      summary: "MyText",
      knowledge_base: nil,
      user: nil,
      status: "MyString",
      view_count: 1,
      upvotes: 1
    ))
  end

  it "renders new article form" do
    render

    assert_select "form[action=?][method=?]", articles_path, "post" do

      assert_select "input[name=?]", "article[title]"

      assert_select "input[name=?]", "article[slug]"

      assert_select "textarea[name=?]", "article[content]"

      assert_select "textarea[name=?]", "article[summary]"

      assert_select "input[name=?]", "article[knowledge_base_id]"

      assert_select "input[name=?]", "article[user_id]"

      assert_select "input[name=?]", "article[status]"

      assert_select "input[name=?]", "article[view_count]"

      assert_select "input[name=?]", "article[upvotes]"
    end
  end
end
