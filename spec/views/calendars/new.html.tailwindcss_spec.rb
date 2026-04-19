# typed: false

require 'rails_helper'

RSpec.describe "calendars/new" do
  let(:user_account) { create_user_account! }
  let(:user) { user_account.user }

  before do
    assign(:user, user)
    assign(:user_account, user_account)
    assign(:calendar, Calendar.new)
  end

  it "renders new calendar form" do
    render

    assert_select "form[action=?][method=?]", user_user_account_calendars_path(user, user_account), "post" do
    end
  end
end
