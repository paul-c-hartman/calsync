json.extract! calendar, :id, :created_at, :updated_at
json.url user_user_account_calendar_url(@user, calendar.user_account, calendar, format: :json)
