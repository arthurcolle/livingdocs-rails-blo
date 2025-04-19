require "rails_helper"

RSpec.describe ArticleTaggingsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/article_taggings").to route_to("article_taggings#index")
    end

    it "routes to #new" do
      expect(get: "/article_taggings/new").to route_to("article_taggings#new")
    end

    it "routes to #show" do
      expect(get: "/article_taggings/1").to route_to("article_taggings#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/article_taggings/1/edit").to route_to("article_taggings#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/article_taggings").to route_to("article_taggings#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/article_taggings/1").to route_to("article_taggings#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/article_taggings/1").to route_to("article_taggings#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/article_taggings/1").to route_to("article_taggings#destroy", id: "1")
    end
  end
end
