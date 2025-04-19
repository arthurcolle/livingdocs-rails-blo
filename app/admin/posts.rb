ActiveAdmin.register Post do
  permit_params :title, :body, :user_id
  
  index do
    selectable_column
    id_column
    column :title
    column :user
    column :created_at
    column :updated_at
    actions
  end
  
  filter :title
  filter :body
  filter :user
  filter :created_at
  
  form do |f|
    f.inputs do
      f.input :user
      f.input :title
      f.input :body, as: :text
    end
    f.actions
  end
  
  show do
    attributes_table do
      row :id
      row :title
      row :body
      row :user
      row :created_at
      row :updated_at
    end
    active_admin_comments
  end
end
