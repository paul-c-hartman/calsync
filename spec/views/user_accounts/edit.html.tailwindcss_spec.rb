# typed: false

require 'rails_helper'

RSpec.describe "user_accounts/edit" do
  let(:user_account) { create_user_account! }
  let(:user) { user_account.user }

  before do
    assign(:user_account, user_account)
    assign(:user, user)
  end

  it "renders the edit user_account form" do
    render

    assert_select "form[action=?][method=?]", user_user_account_path(user, user_account), "post" do
    end
  end
end
