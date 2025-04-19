require 'rails_helper'

RSpec.describe "article_taggings/show", type: :view do
  before(:each) do
    assign(:article_tagging, ArticleTagging.create!(
      article: nil,
      tag: nil,
      user: nil
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
  end
end
