ActiveAdmin.register User do
  # Only allow admin users to access the admin panel
  controller do
    before_action :ensure_admin_user

    def ensure_admin_user
      redirect_to root_path unless current_admin_user || (current_user && current_user.admin?)
    end
  end

  # Display these columns in the index view
  index do
    selectable_column
    id_column
    column :username
    column :email
    column :admin
    column :api_token do |user|
      if user.api_token.present?
        span "Present", class: "status_tag yes"
      else
        span "Missing", class: "status_tag no"
      end
    end
    column :created_at
    actions
  end

  # Filters
  filter :email
  filter :username
  filter :admin
  filter :api_token_present, as: :boolean, label: "Has API Token"
  filter :created_at

  # Set the form parameters that can be submitted
  permit_params :username, :email, :admin, :password, :password_confirmation

  # Customize the form for editing/creating users
  form do |f|
    f.inputs "User Details" do
      f.input :username
      f.input :email
      f.input :admin, as: :boolean
      f.input :password
      f.input :password_confirmation
    end
    f.actions
  end
  
  # Show page customization
  show do
    attributes_table do
      row :id
      row :username
      row :email
      row :admin
      row :created_at
      row :updated_at
      row :api_token do |user|
        if user.api_token.present?
          div class: "api_token_container" do
            div class: "token_field" do
              para user.api_token, class: "token_text"
            end
            div class: "token_actions" do
              link_to "Regenerate Token", regenerate_api_token_admin_user_path(user), 
                method: :post, 
                class: "button",
                data: { confirm: "Are you sure? This will invalidate the current token." }
              link_to "Clear Token", clear_api_token_admin_user_path(user), 
                method: :delete, 
                class: "button",
                data: { confirm: "Are you sure? This will remove API access for this user." }
            end
          end
        else
          div class: "api_token_container" do
            para "No API token generated yet.", class: "empty_token_text"
            link_to "Generate Token", regenerate_api_token_admin_user_path(user), 
              method: :post, 
              class: "button"
          end
        end
      end
    end
    
    panel "API Usage" do
      # You could add API usage statistics here
      para "API usage tracking coming soon."
    end
    
    panel "Posts" do
      table_for resource.posts do
        column :id
        column :title
        column :created_at
        column :actions do |post|
          links = link_to "View", admin_post_path(post)
          links += " | "
          links += link_to "Edit", edit_admin_post_path(post)
          links
        end
      end
    end
    
    panel "Prompts" do
      table_for resource.prompts do
        column :id
        column :title
        column :created_at
      end
    end
    
    active_admin_comments
  end
  
  # Custom actions for API token management
  member_action :regenerate_api_token, method: :post do
    resource.regenerate_api_token!
    redirect_to resource_path, notice: "API token has been regenerated."
  end
  
  member_action :clear_api_token, method: :delete do
    resource.clear_api_token!
    redirect_to resource_path, notice: "API token has been cleared."
  end
end