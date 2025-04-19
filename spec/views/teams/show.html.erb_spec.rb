require 'rails_helper'

RSpec.describe "teams/show", type: :view do
  before(:each) do
    assign(:team, Team.create!(
      name: "Name",
      slug: "Slug",
      description: "MyText",
      organization: nil,
      avatar: "Avatar",
      settings: "MyText",
      visibility: "Visibility"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Slug/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(//)
    expect(rendered).to match(/Avatar/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/Visibility/)
  end
end
