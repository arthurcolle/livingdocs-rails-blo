require 'rails_helper'

RSpec.describe "tags/edit", type: :view do
  let(:tag) {
    Tag.create!(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      organization: nil,
      usage_count: 1
    )
  }

  before(:each) do
    assign(:tag, tag)
  end

  it "renders the edit tag form" do
    render

    assert_select "form[action=?][method=?]", tag_path(tag), "post" do

      assert_select "input[name=?]", "tag[name]"

      assert_select "input[name=?]", "tag[slug]"

      assert_select "textarea[name=?]", "tag[description]"

      assert_select "input[name=?]", "tag[organization_id]"

      assert_select "input[name=?]", "tag[usage_count]"
    end
  end
end
