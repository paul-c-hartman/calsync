# typed: false

require 'rails_helper'

RSpec.describe "flows/new" do
  let(:user) { create_user! }

  before do
    assign(:user, user)
    assign(:flow, Flow.new)
  end

  it "renders new flow form" do
    render

    assert_select "form[action=?][method=?]", user_flows_path(user), "post" do
    end
  end
end
