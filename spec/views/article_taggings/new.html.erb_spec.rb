require 'rails_helper'

RSpec.describe "article_taggings/new", type: :view do
  before(:each) do
    assign(:article_tagging, ArticleTagging.new(
      article: nil,
      tag: nil,
      user: nil
    ))
  end

  it "renders new article_tagging form" do
    render

    assert_select "form[action=?][method=?]", article_taggings_path, "post" do

      assert_select "input[name=?]", "article_tagging[article_id]"

      assert_select "input[name=?]", "article_tagging[tag_id]"

      assert_select "input[name=?]", "article_tagging[user_id]"
    end
  end
end
