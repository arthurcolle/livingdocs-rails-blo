json.extract! navbar_item, :id, :name, :url, :position, :icon, :visible, :created_at, :updated_at
json.url navbar_item_url(navbar_item, format: :json)
