class AgentTaskWorker
  include Sidekiq::Worker
  sidekiq_options queue: :agents, retry: 3

  def perform(task_id)
    task = AgentTask.find_by(id: task_id)
    return unless task

    agent = task.agent
    return unless agent

    begin
      # Update statuses
      agent.update_status(Agent::RUNNING) 
      task.start

      # Process the task using the AgentService
      result = AgentService.new(agent).process_task(task)
      
      # Handle structured outputs based on task name
      if task.name == 'analyze' && result.is_a?(Hash) && result[:analysis].present?
        task.complete_with(:analysis, {
          sentiment: result[:analysis][:sentiment],
          score: result[:analysis][:score],
          entities: result[:analysis][:entities]
        })
      elsif task.name == 'summarize' && result.is_a?(Hash) && result[:summary].present?
        task.complete_with(:summary, {
          title: result[:summary][:title] || "Summary",
          content: result[:summary][:content] || result[:summary].to_s,
          keywords: result[:summary][:keywords] || []
        })
      else
        # Mark the task as completed with generic result
        task.complete(result)
      end
    rescue => e
      # Handle errors
      Rails.logger.error("Error processing task #{task_id}: #{e.message}\n#{e.backtrace.join("\n")}")
      task.fail(e.message)
      agent.update_status(Agent::ERROR)
    ensure
      # Reset agent status if no other tasks are running
      if agent.agent_tasks.where(status: AgentTask::RUNNING).count.zero?
        agent.update_status(Agent::IDLE)
      end
    end
  end
end