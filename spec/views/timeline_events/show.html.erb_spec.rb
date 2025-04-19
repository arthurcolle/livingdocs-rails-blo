require 'rails_helper'

RSpec.describe "timeline_events/show", type: :view do
  before(:each) do
    assign(:timeline_event, TimelineEvent.create!(
      title: "Title",
      description: "MyText",
      event_type: "Event Type",
      object_type: "Object Type",
      object_id: 2,
      user: nil,
      metadata: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Title/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/Event Type/)
    expect(rendered).to match(/Object Type/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(//)
    expect(rendered).to match(/MyText/)
  end
end
