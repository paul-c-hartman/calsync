# typed: false

require 'rails_helper'

RSpec.describe "flows/show" do
  let(:flow) { create_flow! }
  let(:user) { flow.user }

  before do
    assign(:user, user)
    assign(:flow, flow)
  end

  it "renders attributes in <p>" do
    render

    expect(rendered).to include(edit_user_flow_path(user, flow))
    expect(rendered).to include(user_flows_path(user))
  end
end
