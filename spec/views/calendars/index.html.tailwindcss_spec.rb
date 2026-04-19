# typed: false

require 'rails_helper'

RSpec.describe "calendars/index" do
  let(:calendars) { create_calendar!(count: 2, preserve_user: true) }
  let(:user) { calendars.first.user_account.user }

  before do
    assign(:user, user)
    assign(:calendars, calendars)
  end

  it "renders a list of calendars" do
    render

    calendars.each do |calendar|
      expect(rendered).to include(user_user_account_calendar_path(user, calendar.user_account, calendar))
      expect(rendered).to include(edit_user_user_account_calendar_path(user, calendar.user_account, calendar))
    end

    expect(rendered).to include(new_user_user_account_calendar_path(user, calendars.first.user_account))
  end
end
