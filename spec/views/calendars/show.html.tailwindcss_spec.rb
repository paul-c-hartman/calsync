# typed: false

require 'rails_helper'

RSpec.describe "calendars/show" do
  let(:calendar) { create_calendar! }
  let(:user_account) { calendar.user_account }
  let(:user) { user_account.user }

  before do
    assign(:user, user)
    assign(:user_account, user_account)
    assign(:calendar, calendar)
  end

  it "renders attributes in <p>" do
    render

    expect(rendered).to include(edit_user_user_account_calendar_path(user, user_account, calendar))
    expect(rendered).to include(user_calendars_path(user))
  end
end
