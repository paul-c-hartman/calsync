json.extract! flow, :id, :created_at, :updated_at
json.url user_flow_url(@user, flow, format: :json)
