require 'rails_helper'

RSpec.describe "projects/index", type: :view do
  before(:each) do
    assign(:projects, [
      Project.create!(
        name: "Name",
        slug: "Slug",
        description: "MyText",
        team: nil,
        organization: nil,
        status: "Status",
        priority: "Priority"
      ),
      Project.create!(
        name: "Name",
        slug: "Slug",
        description: "MyText",
        team: nil,
        organization: nil,
        status: "Status",
        priority: "Priority"
      )
    ])
  end

  it "renders a list of projects" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Slug".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Status".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Priority".to_s), count: 2
  end
end
