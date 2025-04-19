ActiveAdmin.register CodeChange do
  actions :index, :show

  config.sort_order = 'created_at_desc'
  
  index do
    selectable_column
    id_column
    column :path
    column :file_type
    column :change_type do |change|
      status_tag change.change_type
    end
    column :admin_user
    column :created_at
    actions
  end

  filter :path
  filter :admin_user
  filter :change_type, as: :select, collection: ['create', 'update']
  filter :created_at

  show do
    attributes_table do
      row :id
      row :path
      row :file_type
      row :change_type do |change|
        status_tag change.change_type
      end
      row :admin_user
      row :created_at
      row :updated_at
    end

    panel "Code Diff" do
      if resource.previous_content.present?
        div class: "diff-container" do
          para "Changes between the previous and new code:"
          div raw(resource.diff), class: "code-diff"
        end
      else
        div class: "new-file-container" do
          para "Newly created file:"
          pre resource.new_content, class: "code-content"
        end
      end
    end

    active_admin_comments
  end
  
  # Add custom CSS for diff display
  action_item only: :index do
    link_to "API Documentation", "/admin/api_docs"
  end
  
  # Add a revert action for code changes
  action_item :revert, only: :show do
    link_to "Revert this change", revert_admin_code_change_path(resource), 
      method: :post, 
      data: { confirm: "Are you sure you want to revert this change? This will modify the file back to its previous state." }
  end
  
  member_action :revert, method: :post do
    change = CodeChange.find(params[:id])
    
    if change.previous_content.nil?
      # If it was a file creation, we'd need to delete the file
      flash[:error] = "Cannot revert file creation at this time."
      redirect_to admin_code_change_path(change)
    else
      # Update the file back to its previous state
      begin
        File.write(Rails.root.join(change.path), change.previous_content)
        
        # Log this revert as a new code change
        CodeChange.create!(
          path: change.path,
          previous_content: change.new_content,
          new_content: change.previous_content,
          admin_user: current_admin_user,
          change_type: 'update'
        )
        
        flash[:notice] = "Successfully reverted changes to #{change.path}"
        redirect_to admin_code_change_path(change)
      rescue => e
        flash[:error] = "Failed to revert: #{e.message}"
        redirect_to admin_code_change_path(change)
      end
    end
  end
end