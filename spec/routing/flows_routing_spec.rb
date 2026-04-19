# typed: false

require "rails_helper"

RSpec.describe FlowsController do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/users/1/flows").to route_to("flows#index", user_id: "1")
    end

    it "routes to #new" do
      expect(get: "/users/1/flows/new").to route_to("flows#new", user_id: "1")
    end

    it "routes to #show" do
      expect(get: "/users/1/flows/2").to route_to("flows#show", user_id: "1", id: "2")
    end

    it "routes to #edit" do
      expect(get: "/users/1/flows/2/edit").to route_to("flows#edit", user_id: "1", id: "2")
    end


    it "routes to #create" do
      expect(post: "/users/1/flows").to route_to("flows#create", user_id: "1")
    end

    it "routes to #update via PUT" do
      expect(put: "/users/1/flows/2").to route_to("flows#update", user_id: "1", id: "2")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/users/1/flows/2").to route_to("flows#update", user_id: "1", id: "2")
    end

    it "routes to #destroy" do
      expect(delete: "/users/1/flows/2").to route_to("flows#destroy", user_id: "1", id: "2")
    end
  end
end
