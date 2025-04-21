require 'rails_helper'

RSpec.describe "announcements/index", type: :view do
  before(:each) do
    assign(:announcements, [
      Announcement.create!(
        title: "Title",
        body: "MyText",
        target_audience: "Target Audience"
      ),
      Announcement.create!(
        title: "Title",
        body: "MyText",
        target_audience: "Target Audience"
      )
    ])
  end

  it "renders a list of announcements" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Title".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Target Audience".to_s), count: 2
  end
end
