module ActivityLogsHelper
  def activity_color(action)
    case action.to_s.downcase
    when /create/
      'border-green-500'
    when /update|edit/
      'border-blue-500'
    when /delete|destroy/
      'border-red-500'
    when /login|logout|auth/
      'border-purple-500'
    else
      'border-gray-500'
    end
  end

  def format_activity_title(activity_log)
    target_name = format_target_name(activity_log)
    actor_name = format_actor_name(activity_log)
    
    case activity_log.action.to_s.downcase
    when /create/
      "#{actor_name} created #{activity_log.target_type.downcase} #{target_name}"
    when /update|edit/
      "#{actor_name} updated #{activity_log.target_type.downcase} #{target_name}"
    when /delete|destroy/
      "#{actor_name} deleted #{activity_log.target_type.downcase} #{target_name}"
    else
      "#{actor_name} performed #{activity_log.action} on #{activity_log.target_type.downcase} #{target_name}"
    end
  end

  def get_actor_initial(activity_log)
    return 'S' if activity_log.actor_type.downcase != 'user'
    
    actor = User.find_by(id: activity_log.actor_id)
    if actor && actor.respond_to?(:username) && actor.username.present?
      actor.username.first.upcase
    else
      activity_log.actor_id.to_s.first.upcase
    end
  rescue
    '?'
  end

  def format_actor_name(activity_log)
    return 'System' if activity_log.actor_type.downcase != 'user'
    
    actor = User.find_by(id: activity_log.actor_id)
    if actor && actor.respond_to?(:username) && actor.username.present?
      actor.username
    else
      "User ##{activity_log.actor_id}"
    end
  rescue
    "User ##{activity_log.actor_id}"
  end

  def format_target_name(activity_log)
    return "#{activity_log.target_id}" unless activity_log.target_type.present?
    
    # Find the target record if it exists
    target_class = activity_log.target_type.constantize rescue nil
    target = target_class&.find_by(id: activity_log.target_id) rescue nil
    
    if target
      if target.respond_to?(:name) && target.name.present?
        target.name
      elsif target.respond_to?(:title) && target.title.present?
        target.title
      else
        "##{activity_log.target_id}"
      end
    else
      "##{activity_log.target_id} (deleted)"
    end
  rescue
    "##{activity_log.target_id}"
  end

  def format_organization_name(activity_log)
    return 'N/A' unless activity_log.organization_id.present?
    
    org = Organization.find_by(id: activity_log.organization_id)
    if org && org.respond_to?(:name) && org.name.present?
      org.name
    else
      "##{activity_log.organization_id}"
    end
  rescue
    "##{activity_log.organization_id}"
  end

  def can_modify_activity_log?(activity_log)
    # Customize this based on your actual user permission logic
    current_user && (current_user.admin? || 
                    (activity_log.user_id.present? && activity_log.user_id == current_user.id) ||
                    (activity_log.organization_id.present? && current_user.organization_id == activity_log.organization_id))
  rescue
    false
  end
end