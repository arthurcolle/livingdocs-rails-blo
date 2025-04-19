class FileUploadsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_file_upload, only: [:show, :edit, :update, :destroy, :download, :preview]
  
  # GET /file_uploads
  def index
    # If kaminari is available, use pagination
    if FileUpload.respond_to?(:page)
      @file_uploads = current_user.file_uploads.recent.page(params[:page]).per(20)
    else
      @file_uploads = current_user.file_uploads.recent.limit(20)
    end
  end

  # GET /file_uploads/images
  def images
    if FileUpload.respond_to?(:page)
      @file_uploads = current_user.file_uploads.by_file_type('image').recent.page(params[:page]).per(20)
    else
      @file_uploads = current_user.file_uploads.by_file_type('image').recent.limit(20)
    end
    render :index
  end

  # GET /file_uploads/documents
  def documents
    if FileUpload.respond_to?(:page)
      @file_uploads = current_user.file_uploads.by_file_type('document').recent.page(params[:page]).per(20)
    else
      @file_uploads = current_user.file_uploads.by_file_type('document').recent.limit(20)
    end
    render :index
  end

  # GET /file_uploads/media
  def media
    if FileUpload.respond_to?(:page)
      @file_uploads = current_user.file_uploads.where(file_type: ['video', 'audio']).recent.page(params[:page]).per(20)
    else
      @file_uploads = current_user.file_uploads.where(file_type: ['video', 'audio']).recent.limit(20)
    end
    render :index
  end

  # GET /file_uploads/1
  def show
  end

  # GET /file_uploads/new
  def new
    @file_upload = current_user.file_uploads.new
  end

  # POST /file_uploads
  def create
    @file_upload = current_user.file_uploads.new(file_upload_params)
    
    if @file_upload.save
      redirect_to @file_upload, notice: 'File was successfully uploaded.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /file_uploads/1/edit
  def edit
  end

  # PATCH/PUT /file_uploads/1
  def update
    if @file_upload.update(file_upload_params)
      redirect_to @file_upload, notice: 'File details were successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /file_uploads/1
  def destroy
    @file_upload.destroy
    redirect_to file_uploads_url, notice: 'File was successfully deleted.'
  end
  
  # GET /file_uploads/1/download
  def download
    redirect_to rails_blob_path(@file_upload.file, disposition: "attachment")
  end
  
  # GET /file_uploads/1/preview
  def preview
    if @file_upload.previewable?
      redirect_to rails_blob_path(@file_upload.file, disposition: "inline")
    else
      redirect_to @file_upload, alert: 'This file type cannot be previewed.'
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_file_upload
      @file_upload = current_user.file_uploads.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      redirect_to file_uploads_path, alert: 'File not found or you do not have permission to access it.'
    end

    # Only allow a list of trusted parameters through.
    def file_upload_params
      params.require(:file_upload).permit(:name, :description, :file_type, :file)
    end
end