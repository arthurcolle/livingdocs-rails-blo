require 'rails_helper'

RSpec.describe "tags/index", type: :view do
  before(:each) do
    assign(:tags, [
      Tag.create!(
        name: "Name",
        slug: "Slug",
        description: "MyText",
        organization: nil,
        usage_count: 2
      ),
      Tag.create!(
        name: "Name",
        slug: "Slug",
        description: "MyText",
        organization: nil,
        usage_count: 2
      )
    ])
  end

  it "renders a list of tags" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Slug".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
  end
end
