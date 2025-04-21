require 'rails_helper'

RSpec.describe "announcements/edit", type: :view do
  let(:announcement) {
    Announcement.create!(
      title: "MyString",
      body: "MyText",
      target_audience: "MyString"
    )
  }

  before(:each) do
    assign(:announcement, announcement)
  end

  it "renders the edit announcement form" do
    render

    assert_select "form[action=?][method=?]", announcement_path(announcement), "post" do

      assert_select "input[name=?]", "announcement[title]"

      assert_select "textarea[name=?]", "announcement[body]"

      assert_select "input[name=?]", "announcement[target_audience]"
    end
  end
end
