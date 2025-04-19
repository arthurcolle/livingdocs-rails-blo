require 'rails_helper'

RSpec.describe "articles/edit", type: :view do
  let(:article) {
    Article.create!(
      title: "MyString",
      slug: "MyString",
      content: "MyText",
      summary: "MyText",
      knowledge_base: nil,
      user: nil,
      status: "MyString",
      view_count: 1,
      upvotes: 1
    )
  }

  before(:each) do
    assign(:article, article)
  end

  it "renders the edit article form" do
    render

    assert_select "form[action=?][method=?]", article_path(article), "post" do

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
