class TaskTemplatesController < InheritedResources::Base

  private

    def task_template_params
      params.require(:task_template).permit(:name, :description, :template)
    end

end
