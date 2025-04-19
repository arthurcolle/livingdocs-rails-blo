require 'rails_helper'

RSpec.describe "teams/index", type: :view do
  before(:each) do
    assign(:teams, [
      Team.create!(
        name: "Name",
        slug: "Slug",
        description: "MyText",
        organization: nil,
        avatar: "Avatar",
        settings: "MyText",
        visibility: "Visibility"
      ),
      Team.create!(
        name: "Name",
        slug: "Slug",
        description: "MyText",
        organization: nil,
        avatar: "Avatar",
        settings: "MyText",
        visibility: "Visibility"
      )
    ])
  end

  it "renders a list of teams" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Slug".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Avatar".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Visibility".to_s), count: 2
  end
end
