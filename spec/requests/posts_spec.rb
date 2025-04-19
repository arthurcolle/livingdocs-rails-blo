require 'rails_helper'

RSpec.describe "Posts", type: :request do
  let(:user) { create(:user) }
  let(:valid_attributes) { 
    { title: "Test Post", body: "This is a test post body with enough content." }
  }
  let(:invalid_attributes) { 
    { title: "", body: "too short" }
  }

  describe "GET /index" do
    it "renders a successful response" do
      Post.create!(valid_attributes.merge(user: user))
      get posts_path
      expect(response).to be_successful
    end
  end

  describe "GET /show" do
    it "renders a successful response" do
      post = Post.create!(valid_attributes.merge(user: user))
      get post_path(post)
      expect(response).to be_successful
    end
  end

  describe "GET /new" do
    it "redirects to sign in for unauthenticated users" do
      get new_post_path
      expect(response).to redirect_to(new_user_session_path)
    end

    it "renders a successful response for authenticated users" do
      sign_in user
      get new_post_path
      expect(response).to be_successful
    end
  end

  describe "GET /edit" do
    it "requires authentication" do
      post = Post.create!(valid_attributes.merge(user: user))
      get edit_post_path(post)
      expect(response).to redirect_to(new_user_session_path)
    end

    it "only allows post owners to edit" do
      other_user = create(:user)
      post = Post.create!(valid_attributes.merge(user: user))
      
      sign_in other_user
      get edit_post_path(post)
      expect(response).to redirect_to(posts_path)
      expect(flash[:alert]).to include("not authorized")
    end

    it "allows post owners to edit" do
      post = Post.create!(valid_attributes.merge(user: user))
      
      sign_in user
      get edit_post_path(post)
      expect(response).to be_successful
    end
  end

  describe "POST /create" do
    context "with valid parameters" do
      it "creates a new Post and redirects" do
        sign_in user
        expect {
          post posts_path, params: { post: valid_attributes }
        }.to change(Post, :count).by(1)
        
        expect(response).to redirect_to(post_path(Post.last))
        expect(flash[:notice]).to include("successfully created")
      end
    end

    context "with invalid parameters" do
      it "does not create a new Post and renders new form" do
        sign_in user
        expect {
          post posts_path, params: { post: invalid_attributes }
        }.to change(Post, :count).by(0)
        
        expect(response).to have_http_status(:ok)
        expect(response).to render_template(:new)
      end
    end
  end

  describe "PATCH /update" do
    context "with valid parameters" do
      let(:new_attributes) {
        { title: "Updated Title", body: "This is an updated post body with plenty of content." }
      }

      it "updates the requested post and redirects" do
        post = Post.create!(valid_attributes.merge(user: user))
        sign_in user
        
        patch post_path(post), params: { post: new_attributes }
        post.reload
        
        expect(post.title).to eq("Updated Title")
        expect(post.body).to eq("This is an updated post body with plenty of content.")
        expect(response).to redirect_to(post_path(post))
        expect(flash[:notice]).to include("successfully updated")
      end
    end

    context "with invalid parameters" do
      it "renders edit form" do
        post = Post.create!(valid_attributes.merge(user: user))
        sign_in user
        
        patch post_path(post), params: { post: invalid_attributes }
        expect(response).to have_http_status(:ok)
        expect(response).to render_template(:edit)
      end
    end
  end

  describe "DELETE /destroy" do
    it "destroys the requested post and redirects" do
      post = Post.create!(valid_attributes.merge(user: user))
      sign_in user
      
      expect {
        delete post_path(post)
      }.to change(Post, :count).by(-1)
      
      expect(response).to redirect_to(posts_path)
      expect(flash[:notice]).to include("successfully deleted")
    end

    it "prevents non-owners from deleting posts" do
      post = Post.create!(valid_attributes.merge(user: user))
      other_user = create(:user)
      sign_in other_user
      
      expect {
        delete post_path(post)
      }.to change(Post, :count).by(0)
      
      expect(response).to redirect_to(posts_path)
      expect(flash[:alert]).to include("not authorized")
    end
  end
end