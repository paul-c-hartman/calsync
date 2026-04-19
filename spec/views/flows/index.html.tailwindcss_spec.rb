# typed: false

require 'rails_helper'

RSpec.describe "flows/index" do
  let(:flows) { create_flow!(count: 2) }
  let(:user) { flows.first.user }

  before do
    assign(:user, user)
    assign(:flows, flows)
  end

  it "renders a list of flows" do
    render

    flows.each do |flow|
      expect(rendered).to include(user_flow_path(user, flow))
      expect(rendered).to include(edit_user_flow_path(user, flow))
    end

    expect(rendered).to include(new_user_flow_path(user))
  end
end
