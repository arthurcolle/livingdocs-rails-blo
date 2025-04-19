ActiveAdmin.register AdminUser do
  permit_params :email, :password, :password_confirmation

  index do
    selectable_column
    id_column
    column :email
    column :current_sign_in_at
    column :sign_in_count
    column :created_at
    column :api_token do |admin|
      if admin.api_token.present?
        span "Present", class: "status_tag yes"
      else
        span "Missing", class: "status_tag no"
      end
    end
    actions
  end

  filter :email
  filter :current_sign_in_at
  filter :sign_in_count
  filter :created_at
  filter :api_token_present, as: :boolean, label: "Has API Token"

  form do |f|
    f.inputs do
      f.input :email
      f.input :password
      f.input :password_confirmation
    end
    f.actions
  end
  
  show do
    attributes_table do
      row :id
      row :email
      row :created_at
      row :updated_at
      row :sign_in_count
      row :current_sign_in_at
      row :last_sign_in_at
      row :current_sign_in_ip
      row :last_sign_in_ip
      row :api_token do |admin|
        if admin.api_token.present?
          div class: "api_token_container" do
            div class: "token_field" do
              para admin.api_token, class: "token_text"
            end
            div class: "token_actions" do
              link_to "Regenerate Token", regenerate_api_token_admin_admin_user_path(admin), 
                method: :post, 
                class: "button",
                data: { confirm: "Are you sure? This will invalidate the current token." }
              link_to "Clear Token", clear_api_token_admin_admin_user_path(admin), 
                method: :delete, 
                class: "button",
                data: { confirm: "Are you sure? This will remove API access for this admin user." }
            end
          end
        else
          div class: "api_token_container" do
            para "No API token generated yet.", class: "empty_token_text"
            link_to "Generate Token", regenerate_api_token_admin_admin_user_path(admin), 
              method: :post, 
              class: "button"
          end
        end
      end
    end
    active_admin_comments
  end
  
  member_action :regenerate_api_token, method: :post do
    resource.regenerate_api_token!
    redirect_to resource_path, notice: "API token has been regenerated."
  end
  
  member_action :clear_api_token, method: :delete do
    resource.clear_api_token!
    redirect_to resource_path, notice: "API token has been cleared."
  end
end
