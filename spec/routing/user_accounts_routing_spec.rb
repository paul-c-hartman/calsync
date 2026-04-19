# typed: false

require "rails_helper"

RSpec.describe UserAccountsController do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/users/1/user_accounts").to route_to("user_accounts#index", user_id: "1")
    end

    it "routes to #new" do
      expect(get: "/users/1/user_accounts/new").to route_to("user_accounts#new", user_id: "1")
    end

    it "routes to #show" do
      expect(get: "/users/1/user_accounts/2").to route_to("user_accounts#show", user_id: "1", id: "2")
    end

    it "routes to #edit" do
      expect(get: "/users/1/user_accounts/2/edit").to route_to("user_accounts#edit", user_id: "1", id: "2")
    end


    it "routes to #create" do
      expect(post: "/users/1/user_accounts").to route_to("user_accounts#create", user_id: "1")
    end

    it "routes to #update via PUT" do
      expect(put: "/users/1/user_accounts/2").to route_to("user_accounts#update", user_id: "1", id: "2")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/users/1/user_accounts/2").to route_to("user_accounts#update", user_id: "1", id: "2")
    end

    it "routes to #destroy" do
      expect(delete: "/users/1/user_accounts/2").to route_to("user_accounts#destroy", user_id: "1", id: "2")
    end
  end
end
