class TaskAssignmentsController < InheritedResources::Base

  private

    def task_assignment_params
      params.require(:task_assignment).permit(:task_id, :user_id, :assigned_at)
    end

end
