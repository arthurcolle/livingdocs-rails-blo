json.extract! timeline_event, :id, :title, :description, :event_type, :object_type, :object_id, :user_id, :happened_at, :metadata, :created_at, :updated_at
json.url timeline_event_url(timeline_event, format: :json)
