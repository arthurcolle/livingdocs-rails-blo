require 'rails_helper'

RSpec.describe "article_taggings/edit", type: :view do
  let(:article_tagging) {
    ArticleTagging.create!(
      article: nil,
      tag: nil,
      user: nil
    )
  }

  before(:each) do
    assign(:article_tagging, article_tagging)
  end

  it "renders the edit article_tagging form" do
    render

    assert_select "form[action=?][method=?]", article_tagging_path(article_tagging), "post" do

      assert_select "input[name=?]", "article_tagging[article_id]"

      assert_select "input[name=?]", "article_tagging[tag_id]"

      assert_select "input[name=?]", "article_tagging[user_id]"
    end
  end
end
