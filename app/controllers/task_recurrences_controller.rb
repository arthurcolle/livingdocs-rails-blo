class TaskRecurrencesController < InheritedResources::Base

  private

    def task_recurrence_params
      params.require(:task_recurrence).permit(:task_id, :rule, :next_occurrence)
    end

end
