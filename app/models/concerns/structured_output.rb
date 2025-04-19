module StructuredOutput
  extend ActiveSupport::Concern

  class_methods do
    # Define a structured output schema for the model
    # Example:
    #   structured_output :summary, {
    #     fields: {
    #       title: { type: :string, required: true },
    #       points: { type: :array, of: :string, required: true },
    #       score: { type: :integer, min: 0, max: 10 }
    #     },
    #     description: "A summarization result"
    #   }
    def structured_output(name, schema)
      @output_schemas ||= {}
      @output_schemas[name.to_sym] = schema

      # Define an accessor method for the structured output
      define_method(name) do
        serialized_output = self.output || "{}"
        parsed_output = JSON.parse(serialized_output) rescue {}

        # Return the parsed output or nil if not present
        parsed_output[name.to_s] || parsed_output[name.to_sym]
      end

      # Define a setter method for the structured output
      define_method("#{name}=") do |value|
        # Deserialize current output
        serialized_output = self.output || "{}"
        parsed_output = JSON.parse(serialized_output) rescue {}

        # Validate new value against schema
        validation_result = validate_against_schema(value, schema)

        # If validation fails, raise an error
        unless validation_result[:valid]
          raise ArgumentError, "Invalid #{name} data: #{validation_result[:errors].join(', ')}"
        end

        # Update the output with new value
        parsed_output[name.to_s] = value
        self.output = parsed_output.to_json

        value
      end
    end

    # Retrieve all defined schemas
    def output_schemas
      @output_schemas || {}
    end
  end

  # Instance method to validate data against a schema
  def validate_against_schema(data, schema)
    errors = []

    # Skip validation if schema doesn't define fields
    return { valid: true, errors: [] } unless schema[:fields]

    schema[:fields].each do |field_name, field_spec|
      field_value = data[field_name.to_s] || data[field_name.to_sym]

      # Check required fields
      if field_spec[:required] && field_value.nil?
        errors << "#{field_name} is required"
        next
      end

      # Skip further validation if value isn't present
      next if field_value.nil?

      # Type validation
      case field_spec[:type]
      when :string
        unless field_value.is_a?(String)
          errors << "#{field_name} must be a string"
        end

        # Min/max length validation
        if field_spec[:min_length] && field_value.length < field_spec[:min_length]
          errors << "#{field_name} must be at least #{field_spec[:min_length]} characters"
        end

        if field_spec[:max_length] && field_value.length > field_spec[:max_length]
          errors << "#{field_name} must be at most #{field_spec[:max_length]} characters"
        end

      when :integer, :number
        unless field_value.is_a?(Numeric)
          errors << "#{field_name} must be a number"
        end

        # Min/max validation
        if field_spec[:min] && field_value < field_spec[:min]
          errors << "#{field_name} must be at least #{field_spec[:min]}"
        end

        if field_spec[:max] && field_value > field_spec[:max]
          errors << "#{field_name} must be at most #{field_spec[:max]}"
        end

      when :boolean
        unless [ true, false ].include?(field_value)
          errors << "#{field_name} must be a boolean"
        end

      when :array
        unless field_value.is_a?(Array)
          errors << "#{field_name} must be an array"
        end

        # Validate array items if 'of' type is specified
        if field_spec[:of] && field_value.is_a?(Array)
          field_value.each_with_index do |item, index|
            case field_spec[:of]
            when :string
              unless item.is_a?(String)
                errors << "#{field_name}[#{index}] must be a string"
              end
            when :integer, :number
              unless item.is_a?(Numeric)
                errors << "#{field_name}[#{index}] must be a number"
              end
            when :boolean
              unless [ true, false ].include?(item)
                errors << "#{field_name}[#{index}] must be a boolean"
              end
            end
          end
        end

        # Min/max length validation
        if field_spec[:min_items] && field_value.length < field_spec[:min_items]
          errors << "#{field_name} must have at least #{field_spec[:min_items]} items"
        end

        if field_spec[:max_items] && field_value.length > field_spec[:max_items]
          errors << "#{field_name} must have at most #{field_spec[:max_items]} items"
        end

      when :object
        unless field_value.is_a?(Hash)
          errors << "#{field_name} must be an object"
        end

        # Validate nested object against schema if provided
        if field_spec[:properties] && field_value.is_a?(Hash)
          nested_result = validate_against_schema(field_value, { fields: field_spec[:properties] })
          errors.concat(nested_result[:errors]) unless nested_result[:valid]
        end
      end

      # Enum validation
      if field_spec[:enum] && !field_spec[:enum].include?(field_value)
        errors << "#{field_name} must be one of: #{field_spec[:enum].join(', ')}"
      end
    end

    { valid: errors.empty?, errors: errors }
  end

  # Get a list of all supported output types
  def available_output_types
    self.class.output_schemas.keys
  end

  # Get the schema for a specific output type
  def schema_for(output_type)
    self.class.output_schemas[output_type.to_sym]
  end
end
