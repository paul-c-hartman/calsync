# typed: false

require 'rails_helper'

RSpec.describe "Sessions" do
  before do
    # Clear the session before each test to ensure a clean state
    session ||= {} # session is not defined until a request is made
    session.clear
  end

  describe "Authentication flow" do
    it "logs in a user with Google" do
      get "/auth/google_oauth2/callback"

      expect(response).to redirect_to(root_path)
      expect(session[:user_id]).not_to be_nil
      user = User.find(session[:user_id])
      expect(user.user_accounts.first.provider).to eq("google_oauth2")
    end

    it "logs in a user with Microsoft" do
      get "/auth/microsoft_graph/callback"

      expect(response).to redirect_to(root_path)
      expect(session[:user_id]).not_to be_nil
      user = User.find(session[:user_id])
      expect(user.user_accounts.first.provider).to eq("microsoft_graph")
    end
  end

  describe "GET /login" do
    it "returns http success" do
      get "/login"
      expect(response).to have_http_status(:success)
    end

    it "displays the login page" do
      get "/login"
      # Check for presence of login options
      expect(response.body).to include("Login with Google")
      expect(response.body).to include("Login with Microsoft")
    end
  end

  describe "GET failure" do
    it "redirects to login page" do
      get "/auth/failure"
      expect(response).to redirect_to(login_path)
    end
  end

  describe "DELETE destroy" do
    it "clears the session and redirects to root path" do
      delete "/logout"
      expect(session[:user_id]).to be_nil
      expect(response).to redirect_to(root_path)
    end
  end
end
