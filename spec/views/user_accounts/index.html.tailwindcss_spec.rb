# typed: false

require 'rails_helper'

RSpec.describe "user_accounts/index" do
  let(:user_accounts) { create_user_account!(count: 2, preserve_user: true) }
  let(:user) { user_accounts.first.user }

  before do
    assign(:user_accounts, user_accounts)
    assign(:user, user)
  end

  it "renders a list of user_accounts" do
    render

    user_accounts.each do |user_account|
      expect(rendered).to include(user_account.email)
      expect(rendered).to include(user_user_account_path(user, user_account))
      expect(rendered).to include(edit_user_user_account_path(user, user_account))
    end

    expect(rendered).to include(new_user_user_account_path(user))
  end
end
