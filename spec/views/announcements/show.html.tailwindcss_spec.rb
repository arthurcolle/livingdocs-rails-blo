require 'rails_helper'

RSpec.describe "announcements/show", type: :view do
  before(:each) do
    assign(:announcement, Announcement.create!(
      title: "Title",
      body: "MyText",
      target_audience: "Target Audience"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Title/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/Target Audience/)
  end
end
