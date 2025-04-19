class AgentService
  attr_reader :agent

  def initialize(agent)
    @agent = agent
  end

  def process_task(task)
    # Initialize the task processor based on task type
    processor = task_processor_for(task.name)
    
    # Process the task
    processor.process(task.input)
  end

  private

  def task_processor_for(task_name)
    case task_name
    when 'chat'
      ChatTaskProcessor.new(@agent)
    when 'analyze'
      AnalyzeTaskProcessor.new(@agent)
    when 'generate'
      GenerateTaskProcessor.new(@agent)
    when 'research'
      ResearchTaskProcessor.new(@agent)
    when 'execute'
      ExecuteTaskProcessor.new(@agent)
    else
      # Default to a general purpose processor
      DefaultTaskProcessor.new(@agent)
    end
  end

  # Base task processor class
  class BaseTaskProcessor
    attr_reader :agent
    
    def initialize(agent)
      @agent = agent
    end
    
    def process(input)
      raise NotImplementedError, 'Subclasses must implement this method'
    end
    
    protected
    
    def openai_service
      @openai_service ||= OpenAiService.new
    end
    
    def agent_config
      agent.configuration || {}
    end
    
    def agent_capabilities
      agent.capabilities || {}
    end
    
    def with_memory(&block)
      return yield unless agent_capabilities['memory']
      
      # Implement memory context management here
      # For now, just execute the block
      yield
    end
  end

  # Chat task processor
  class ChatTaskProcessor < BaseTaskProcessor
    def process(input)
      messages = input['messages'] || []
      model = agent_config['model'] || 'gpt-4'
      max_tokens = agent_config['max_tokens'] || 1000
      temperature = agent_config['temperature'] || 0.7
      
      with_memory do
        openai_service.chat(
          messages: messages,
          model: model,
          max_tokens: max_tokens,
          temperature: temperature
        )
      end
    end
  end

  # Default task processor for general purpose tasks
  class DefaultTaskProcessor < BaseTaskProcessor
    def process(input)
      # Create a chat message that includes the task description and input
      messages = [
        { role: 'system', content: agent_system_prompt },
        { role: 'user', content: format_user_prompt(input) }
      ]
      
      # Process with the chat processor
      ChatTaskProcessor.new(agent).process({ 'messages' => messages })
    end
    
    private
    
    def agent_system_prompt
      <<~PROMPT
        You are an autonomous agent with the following capabilities:
        #{format_capabilities}
        
        Your primary goal is to assist the user by completing tasks accurately and efficiently.
        #{agent.description}
      PROMPT
    end
    
    def format_capabilities
      capabilities = []
      
      if agent_capabilities['memory']
        capabilities << "- Memory: You can remember previous interactions"
      end
      
      if agent_capabilities['internet_access']
        capabilities << "- Internet Access: You can search for information online"
      end
      
      if agent_capabilities['file_access']
        capabilities << "- File Access: You can read and write files"
      end
      
      if agent_capabilities['tools']&.any?
        capabilities << "- Tools: You have access to the following tools: #{agent_capabilities['tools'].join(', ')}"
      end
      
      capabilities.join("\n")
    end
    
    def format_user_prompt(input)
      if input.is_a?(String)
        input
      elsif input.is_a?(Hash) && input['prompt']
        input['prompt']
      else
        "Please process the following input: #{input.to_json}"
      end
    end
  end

  # Analysis task processor
  class AnalyzeTaskProcessor < BaseTaskProcessor
    def process(input)
      content = input['content'] || ''
      context = input['context'] || ''
      question = input['question'] || 'Analyze this content and provide insights.'
      
      messages = [
        { role: 'system', content: "You are an analytical agent that specializes in analyzing content. #{agent.description}" },
        { role: 'user', content: "#{context}\n\nContent to analyze:\n#{content}\n\n#{question}" }
      ]
      
      response = ChatTaskProcessor.new(agent).process({ 'messages' => messages })
      
      # Format the response into a structured output
      if response && response['choices'] && response['choices'][0] && response['choices'][0]['message']
        content = response['choices'][0]['message']['content']
        
        # Extract sentiment from the response
        sentiment = determine_sentiment(content)
        
        # Extract entities from the response
        entities = extract_entities(content)
        
        # Return structured analysis output
        {
          analysis: {
            sentiment: sentiment[:label],
            score: sentiment[:score],
            entities: entities,
            raw_analysis: content
          }
        }
      else
        # Return original response if structured extraction fails
        response
      end
    end
    
    private
    
    def determine_sentiment(text)
      # Simple sentiment analysis logic - this would be more sophisticated in production
      positive_words = ['good', 'great', 'excellent', 'positive', 'happy', 'fortunate', 'beneficial']
      negative_words = ['bad', 'poor', 'negative', 'unfortunate', 'sad', 'terrible', 'harmful']
      
      # Count occurrences of positive and negative words
      text_downcase = text.downcase
      positive_count = positive_words.sum { |word| text_downcase.scan(/\b#{word}\b/).count }
      negative_count = negative_words.sum { |word| text_downcase.scan(/\b#{word}\b/).count }
      
      # Calculate sentiment score between -1 and 1
      total = positive_count + negative_count
      
      if total == 0
        score = 0.0
        label = 'neutral'
      else
        score = (positive_count - negative_count).to_f / total
        
        if score > 0.25
          label = 'positive'
        elsif score < -0.25
          label = 'negative'
        else
          label = 'neutral'
        end
      end
      
      { score: score.round(2), label: label }
    end
    
    def extract_entities(text)
      # Simple entity extraction - in production, you would use NLP libraries
      entities = []
      
      # Look for capitalized phrases as potential entities
      text.scan(/\b[A-Z][a-zA-Z]*(?:\s+[A-Z][a-zA-Z]*)*\b/).uniq.each do |entity|
        # Skip common sentence starters and short words when alone
        next if entity.length < 3 && entity.split.length == 1
        next if ['I', 'The', 'A', 'An', 'This', 'That', 'These', 'Those'].include?(entity)
        
        # Determine entity type based on context
        type = determine_entity_type(entity, text)
        
        entities << {
          name: entity,
          type: type
        }
      end
      
      entities
    end
    
    def determine_entity_type(entity, context)
      # Simple type determination logic
      person_indicators = ['Mr.', 'Mrs.', 'Ms.', 'Dr.', 'Professor', 'CEO', 'President']
      location_indicators = ['in', 'at', 'from', 'to']
      organization_indicators = ['Inc.', 'Corp.', 'Company', 'Organization', 'Association']
      
      if person_indicators.any? { |indicator| context.include?("#{indicator} #{entity}") }
        'person'
      elsif location_indicators.any? { |indicator| context.include?("#{indicator} #{entity}") }
        'location'
      elsif organization_indicators.any? { |indicator| entity.include?(indicator) }
        'organization'
      else
        'concept'
      end
    end
  end

  # Generation task processor
  class GenerateTaskProcessor < BaseTaskProcessor
    def process(input)
      prompt = input['prompt'] || ''
      format = input['format'] || 'text'
      guidelines = input['guidelines'] || ''
      
      messages = [
        { role: 'system', content: "You are a content generation agent that creates high-quality #{format} content. #{guidelines}\n\n#{agent.description}" },
        { role: 'user', content: prompt }
      ]
      
      ChatTaskProcessor.new(agent).process({ 'messages' => messages })
    end
  end

  # Research task processor
  class ResearchTaskProcessor < BaseTaskProcessor
    def process(input)
      query = input['query'] || ''
      depth = input['depth'] || 'basic'
      
      # Check if the agent has internet access capability
      unless agent_capabilities['internet_access']
        return { error: 'This agent does not have internet access capabilities for research.' }
      end
      
      # TODO: Implement actual research functionality with web searches
      # For now, we'll simulate it with a prompt
      
      messages = [
        { role: 'system', content: "You are a research agent that can find information on the internet. Your research will be #{depth} in depth. #{agent.description}" },
        { role: 'user', content: "Research the following topic and provide a comprehensive answer: #{query}" }
      ]
      
      ChatTaskProcessor.new(agent).process({ 'messages' => messages })
    end
  end

  # Execution task processor
  class ExecuteTaskProcessor < BaseTaskProcessor
    def process(input)
      action = input['action'] || ''
      parameters = input['parameters'] || {}
      
      # TODO: Implement action execution framework
      # This would be where you'd implement tool usage
      
      # For now, return a simulated response
      { 
        result: "Simulated execution of '#{action}' with parameters: #{parameters}.",
        status: 'completed' 
      }
    end
  end
end