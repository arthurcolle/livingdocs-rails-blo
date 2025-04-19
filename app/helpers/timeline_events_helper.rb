module TimelineEventsHelper
  def timeline_event_color(event_type)
    case event_type.to_s.downcase
    when /created|new|added/
      'bg-green-500'
    when /updated|edited|changed/
      'bg-blue-500'
    when /published|deployed|released/
      'bg-indigo-500'
    when /deleted|removed/
      'bg-red-500'
    when /milestone|achievement/
      'bg-purple-500'
    when /comment|feedback/
      'bg-yellow-500'
    else
      'bg-gray-500'
    end
  end
  
  def format_event_target(timeline_event)
    return 'N/A' unless timeline_event.object_type.present? && timeline_event.object_id.present?
    
    begin
      klass = timeline_event.object_type.constantize
      object = klass.find_by(id: timeline_event.object_id)
      
      if object
        if object.respond_to?(:name) && object.name.present?
          object.name
        elsif object.respond_to?(:title) && object.title.present?
          object.title
        else
          "#{klass.model_name.human} ##{timeline_event.object_id}"
        end
      else
        "#{timeline_event.object_type} ##{timeline_event.object_id} (deleted)"
      end
    rescue
      "#{timeline_event.object_type} ##{timeline_event.object_id}"
    end
  end
  
  def format_event_user(timeline_event)
    return 'System' unless timeline_event.user_id.present?
    
    begin
      user = User.find_by(id: timeline_event.user_id)
      if user && user.respond_to?(:username) && user.username.present?
        user.username
      else
        "User ##{timeline_event.user_id}"
      end
    rescue
      "User ##{timeline_event.user_id}"
    end
  end
  
  def event_media_badge(media_type)
    case media_type.to_s.downcase
    when 'image'
      content_tag(:span, 'Image', class: 'px-2 py-1 text-xs rounded-full bg-blue-100 text-blue-800')
    when 'video'
      content_tag(:span, 'Video', class: 'px-2 py-1 text-xs rounded-full bg-purple-100 text-purple-800')
    when 'audio'
      content_tag(:span, 'Audio', class: 'px-2 py-1 text-xs rounded-full bg-green-100 text-green-800')
    when 'document'
      content_tag(:span, 'Document', class: 'px-2 py-1 text-xs rounded-full bg-gray-100 text-gray-800')
    else
      content_tag(:span, media_type.to_s.capitalize, class: 'px-2 py-1 text-xs rounded-full bg-gray-100 text-gray-800')
    end
  end
end