# typed: false

require 'rails_helper'

RSpec.describe "user_accounts/show" do
  let(:user_account) { create_user_account! }
  let(:user) { user_account.user }

  before do
    assign(:user, user)
    assign(:user_account, user_account)
  end

  it "renders attributes in <p>" do
    render

    expect(rendered).to include(user_account.provider.humanize)
    expect(rendered).to include(user_account.email)
  end
end
