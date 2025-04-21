class TaskDependenciesController < InheritedResources::Base

  private

    def task_dependency_params
      params.require(:task_dependency).permit(:task_id, :depends_on_task_id)
    end

end
