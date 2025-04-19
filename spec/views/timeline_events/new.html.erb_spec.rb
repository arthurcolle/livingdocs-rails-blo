require 'rails_helper'

RSpec.describe "timeline_events/new", type: :view do
  before(:each) do
    assign(:timeline_event, TimelineEvent.new(
      title: "MyString",
      description: "MyText",
      event_type: "MyString",
      object_type: "MyString",
      object_id: 1,
      user: nil,
      metadata: "MyText"
    ))
  end

  it "renders new timeline_event form" do
    render

    assert_select "form[action=?][method=?]", timeline_events_path, "post" do

      assert_select "input[name=?]", "timeline_event[title]"

      assert_select "textarea[name=?]", "timeline_event[description]"

      assert_select "input[name=?]", "timeline_event[event_type]"

      assert_select "input[name=?]", "timeline_event[object_type]"

      assert_select "input[name=?]", "timeline_event[object_id]"

      assert_select "input[name=?]", "timeline_event[user_id]"

      assert_select "textarea[name=?]", "timeline_event[metadata]"
    end
  end
end
