require 'rails_helper'

RSpec.describe "timeline_events/edit", type: :view do
  let(:timeline_event) {
    TimelineEvent.create!(
      title: "MyString",
      description: "MyText",
      event_type: "MyString",
      object_type: "MyString",
      object_id: 1,
      user: nil,
      metadata: "MyText"
    )
  }

  before(:each) do
    assign(:timeline_event, timeline_event)
  end

  it "renders the edit timeline_event form" do
    render

    assert_select "form[action=?][method=?]", timeline_event_path(timeline_event), "post" do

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
