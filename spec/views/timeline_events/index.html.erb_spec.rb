require 'rails_helper'

RSpec.describe "timeline_events/index", type: :view do
  before(:each) do
    assign(:timeline_events, [
      TimelineEvent.create!(
        title: "Title",
        description: "MyText",
        event_type: "Event Type",
        object_type: "Object Type",
        object_id: 2,
        user: nil,
        metadata: "MyText"
      ),
      TimelineEvent.create!(
        title: "Title",
        description: "MyText",
        event_type: "Event Type",
        object_type: "Object Type",
        object_id: 2,
        user: nil,
        metadata: "MyText"
      )
    ])
  end

  it "renders a list of timeline_events" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Title".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Event Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Object Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
  end
end
