require 'rails_helper'

RSpec.describe "article_taggings/index", type: :view do
  before(:each) do
    assign(:article_taggings, [
      ArticleTagging.create!(
        article: nil,
        tag: nil,
        user: nil
      ),
      ArticleTagging.create!(
        article: nil,
        tag: nil,
        user: nil
      )
    ])
  end

  it "renders a list of article_taggings" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
