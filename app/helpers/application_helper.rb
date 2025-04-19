module ApplicationHelper
  include BrowserHelper
  
  # Check if current user has admin access (either Admin User or User with admin flag)
  def admin_access?
    admin_user_signed_in? || (user_signed_in? && current_user.admin?)
  end

  # Renders a table for a collection of ActiveRecord objects.
  # columns: an array of:
  #   - Symbol (calls record.send(symbol))
  #   - Array [label, accessor], accessor is Symbol or Proc
  #   - Hash { label => accessor }
  def index_table_for(collection, columns:)
    return content_tag(:p, 'No records found', class: 'text-gray-500') if collection.blank?

    # Parse columns into [{ label:, accessor: Proc }]
    parsed = columns.flat_map do |col|
      case col
      when Symbol
        [{ label: col.to_s.humanize, accessor: ->(r) { r.public_send(col) } }]
      when Array
        label, acc = col
        acc_proc = acc.respond_to?(:call) ? acc : ->(r) { r.public_send(acc) }
        [{ label: label.to_s, accessor: acc_proc }]
      when Hash
        col.map do |label, acc|
          acc_proc = acc.respond_to?(:call) ? acc : ->(r) { r.public_send(acc) }
          { label: label.to_s, accessor: acc_proc }
        end
      else
        raise ArgumentError, "Invalid column specification: #{col.inspect}"
      end
    end

    content_tag :div, class: 'overflow-x-auto w-full' do
      concat(
        content_tag(:table, class: 'min-w-full divide-y divide-gray-200') do
          # Header
          concat(
            content_tag(:thead, class: 'bg-gray-50') do
              content_tag(:tr) do
                safe_join(parsed.map { |c|
                  content_tag(:th, c[:label], class: 'px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider')
                }) +
                content_tag(:th, 'Actions', class: 'px-6 py-3')
              end
            end
          )
          # Body
          concat(
            content_tag(:tbody, class: 'bg-white divide-y divide-gray-200') do
              safe_join(collection.map do |record|
                content_tag(:tr) do
                  safe_join(parsed.map { |c|
                    val = c[:accessor].call(record)
                    disp = if val.is_a?(Time) || val.is_a?(Date)
                             time_ago_in_words(val) + ' ago'
                           else
                             ERB::Util.html_escape(val.to_s)
                           end
                    content_tag(:td, disp, class: 'px-6 py-4 whitespace-nowrap')
                  }) +
                  content_tag(:td, class: 'px-6 py-4 whitespace-nowrap text-right text-sm font-medium') do
                    actions = []
                    actions << link_to('Show', record, class: 'text-indigo-600 hover:text-indigo-900')
                    actions << link_to('Edit', [:edit, record], class: 'text-green-600 hover:text-green-900')
                    actions << link_to('Delete', record, method: :delete, data: { confirm: 'Are you sure?' }, class: 'text-red-600 hover:text-red-900')
                    if block_given?
                      actions << yield(record)
                    end
                    safe_join(actions, ' ')
                  end
                end
              end)
            end
          )
        end
      )
    end
  end
  
  def card_for(object, options = {})
    render 'shared/card', {
      header: options[:header],
      title: options[:title] || object.try(:name) || object.try(:title) || "#{object.class.name} ##{object.id}",
      subtitle: options[:subtitle],
      content: options[:content],
      fields: build_card_fields(object, options[:fields]),
      footer: options[:footer],
      actions: options[:actions]
    }
  end
  
  private
  
  def build_card_fields(object, fields_config)
    return [] unless fields_config
    
    fields_config.map do |field|
      if field.is_a?(Hash)
        field
      elsif field.is_a?(Symbol) || field.is_a?(String)
        {
          label: field.to_s.humanize,
          value: format_field_value(object, field)
        }
      end
    end.compact
  end
  
  def format_field_value(object, field)
    value = object.send(field)
    
    case value
    when Time, Date, DateTime
      value.strftime("%B %d, %Y at %I:%M %p")
    when TrueClass
      "Yes"
    when FalseClass
      "No"
    when NilClass
      "—"
    else
      value.to_s
    end
  end
end
