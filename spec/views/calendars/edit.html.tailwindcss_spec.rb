# typed: false

require 'rails_helper'

RSpec.describe "calendars/edit" do
  let(:calendar) { create_calendar! }
  let(:user_account) { calendar.user_account }
  let(:user) { user_account.user }

  before do
    assign(:user, user)
    assign(:user_account, user_account)
    assign(:calendar, calendar)
  end

  it "renders the edit calendar form" do
    render

    assert_select "form[action=?][method=?]", user_user_account_calendar_path(user, user_account, calendar), "post" do
    end
  end
end
