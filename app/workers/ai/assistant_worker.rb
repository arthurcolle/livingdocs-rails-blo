module AI
  class AssistantWorker < ApplicationWorker
    sidekiq_options queue: :ai_assistant, retry: 3
    
    def perform(operation, user_id, *args)
      log("Processing #{operation} for user ##{user_id}")
      
      begin
        user = User.find(user_id)
        service = OpenAiService.new
        
        case operation.to_sym
        when :create_assistant
          handle_create_assistant(service, user, *args)
        when :create_thread
          handle_create_thread(service, user, *args)
        when :add_message
          handle_add_message(service, user, *args)
        when :run_thread
          handle_run_thread(service, user, *args)
        when :poll_run
          handle_poll_run(service, user, *args)
        when :get_messages
          handle_get_messages(service, user, *args)
        else
          log("Unknown assistant operation: #{operation}")
          return
        end
        
        log("Successfully processed #{operation} for user ##{user_id}")
      rescue ActiveRecord::RecordNotFound
        log("User ##{user_id} not found")
      rescue => e
        log_error(e, { operation: operation, user_id: user_id, args: args })
        raise # Re-raise to trigger Sidekiq retry
      end
    end
    
    private
    
    def handle_create_assistant(service, user, params = {})
      model = params[:model] || "gpt-4o"
      name = params[:name] || "Assistant for #{user.username}"
      instructions = params[:instructions] || "You are a helpful assistant."
      tools = params[:tools] || []
      
      response = service.create_assistant(
        model: model,
        name: name,
        instructions: instructions,
        tools: tools
      )
      
      # Save the assistant reference to the database
      assistant_id = response["id"]
      log("Created assistant #{assistant_id} for user ##{user.id}")
      
      # Here you would save this to your database
      # For example: user.update(assistant_id: assistant_id)
      
      response
    end
    
    def handle_create_thread(service, user, _params = {})
      response = service.create_thread
      
      # Save the thread reference to the database
      thread_id = response["id"]
      log("Created thread #{thread_id} for user ##{user.id}")
      
      # Here you would save this to your database
      
      response
    end
    
    def handle_add_message(service, user, thread_id, content, role = "user")
      response = service.add_message_to_thread(
        thread_id: thread_id,
        content: content,
        role: role
      )
      
      message_id = response["id"]
      log("Added message #{message_id} to thread #{thread_id} for user ##{user.id}")
      
      response
    end
    
    def handle_run_thread(service, user, thread_id, assistant_id)
      response = service.run_thread(
        thread_id: thread_id,
        assistant_id: assistant_id
      )
      
      run_id = response["id"]
      status = response["status"]
      log("Started run #{run_id} with status #{status} on thread #{thread_id} for user ##{user.id}")
      
      # Schedule a job to poll the run status
      self.class.perform_in(2.seconds, :poll_run, user.id, thread_id, run_id)
      
      response
    end
    
    def handle_poll_run(service, user, thread_id, run_id)
      response = service.retrieve_run(
        thread_id: thread_id,
        run_id: run_id
      )
      
      status = response["status"]
      log("Polled run #{run_id} with status #{status} on thread #{thread_id} for user ##{user.id}")
      
      case status
      when "queued", "in_progress"
        # Schedule another poll
        self.class.perform_in(2.seconds, :poll_run, user.id, thread_id, run_id)
      when "completed"
        # Get the messages
        self.class.perform_async(:get_messages, user.id, thread_id)
      when "requires_action"
        # Handle function calling (not implemented here)
        log("Run requires action - function calling not implemented yet")
      when "failed", "cancelled", "expired"
        log("Run failed with status #{status}")
      end
      
      response
    end
    
    def handle_get_messages(service, user, thread_id)
      response = service.retrieve_thread_messages(thread_id: thread_id)
      
      messages = response["data"]
      log("Retrieved #{messages.size} messages from thread #{thread_id} for user ##{user.id}")
      
      # Process the messages
      # Here you would save these to your database and potentially notify the user
      
      response
    end
  end
end