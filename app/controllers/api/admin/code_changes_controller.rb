module Api
  module Admin
    class CodeChangesController < Api::Admin::BaseController
      before_action :set_file_path, only: [:show, :update]
      
      # GET /api/admin/code_changes
      def index
        file_list = Dir.glob("#{Rails.root}/**/*.{rb,js,css,html.erb,scss,yml}")
                     .reject { |f| f.include?('/tmp/') || f.include?('/log/') }
                     .map { |f| f.gsub("#{Rails.root}/", '') }
        
        render json: { files: file_list }
      end
      
      # GET /api/admin/code_changes/:path
      def show
        if File.exist?(@file_path)
          render json: { 
            path: params[:path],
            content: File.read(@file_path)
          }
        else
          render_not_found
        end
      end
      
      # PUT/PATCH /api/admin/code_changes/:path
      def update
        if file_exists?
          previous_content = File.read(@file_path)
          
          begin
            # Create or update file
            File.write(@file_path, params[:content])
            
            # Log the change
            log_code_change(params[:path], previous_content, params[:content])
            
            render json: { 
              success: true, 
              message: "File updated successfully",
              path: params[:path]
            }
          rescue => e
            render json: { 
              success: false, 
              error: e.message 
            }, status: :unprocessable_entity
          end
        else
          # Check if we need to create directories
          dir = File.dirname(@file_path)
          unless Dir.exist?(dir)
            FileUtils.mkdir_p(dir)
          end
          
          begin
            # Create new file
            File.write(@file_path, params[:content])
            
            # Log the change
            log_code_change(params[:path], nil, params[:content])
            
            render json: { 
              success: true, 
              message: "File created successfully",
              path: params[:path]
            }, status: :created
          rescue => e
            render json: { 
              success: false, 
              error: e.message 
            }, status: :unprocessable_entity
          end
        end
      end
      
      private
      
      def set_file_path
        @file_path = File.join(Rails.root, params[:path])
      end
      
      def file_exists?
        File.exist?(@file_path)
      end
      
      def log_code_change(path, previous_content, new_content)
        change_type = previous_content.nil? ? 'create' : 'update'
        
        CodeChange.create!(
          path: path,
          previous_content: previous_content,
          new_content: new_content,
          admin_user: current_admin_user,
          change_type: change_type
        )
        
        Rails.logger.info("CODE CHANGE by #{current_admin_user.email}: #{path} (#{change_type})")
      end
    end
  end
end