require 'rails_helper'

RSpec.describe "integrations/new", type: :view do
  before(:each) do
    assign(:integration, Integration.new(
      name: "MyString",
      provider: "MyString",
      active: false,
      settings: "MyText"
    ))
  end

  it "renders new integration form" do
    render

    assert_select "form[action=?][method=?]", integrations_path, "post" do

      assert_select "input[name=?]", "integration[name]"

      assert_select "input[name=?]", "integration[provider]"

      assert_select "input[name=?]", "integration[active]"

      assert_select "textarea[name=?]", "integration[settings]"
    end
  end
end
