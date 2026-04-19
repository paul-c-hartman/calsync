# typed: false

require 'rails_helper'

RSpec.describe "flows/edit" do
  let(:flow) { create_flow! }
  let(:user) { flow.user }

  before do
    assign(:user, user)
    assign(:flow, flow)
  end

  it "renders the edit flow form" do
    render

    assert_select "form[action=?][method=?]", user_flow_path(user, flow), "post" do
    end
  end
end
