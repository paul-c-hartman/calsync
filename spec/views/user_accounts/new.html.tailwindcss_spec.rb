# typed: false

require 'rails_helper'

RSpec.describe "user_accounts/new" do
  let(:user_account) { UserAccount.new }
  let(:user) { create_user! }

  before do
    assign(:user_account, user_account)
    assign(:user, user)
  end

  it "renders new user_account form" do
    render

    assert_select "form[action=?][method=?]", user_user_accounts_path(user), "post" do
    end
  end
end
