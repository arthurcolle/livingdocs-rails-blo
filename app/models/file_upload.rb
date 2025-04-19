class FileUpload < ApplicationRecord
  include Searchable
  
  belongs_to :user
  has_one_attached :file
  
  # Validations
  validates :name, presence: true
  validates :file, presence: true
  validates :file_type, presence: true
  
  # Make sure the model is searchable
  searchable_on :name, :description, :file_type
  
  # Set default values
  before_create :set_defaults
  
  # Callback to extract file metadata
  after_save :extract_metadata, if: -> { saved_change_to_file_attachment_id? }
  
  # Scopes
  scope :by_file_type, ->(type) { where(file_type: type) }
  scope :recent, -> { order(created_at: :desc) }
  
  # File type constants
  FILE_TYPES = {
    image: %w[jpg jpeg png gif svg webp],
    document: %w[pdf doc docx txt rtf],
    spreadsheet: %w[xls xlsx csv],
    presentation: %w[ppt pptx],
    code: %w[rb py js html css java cpp c php],
    archive: %w[zip rar tar gz],
    video: %w[mp4 avi mov wmv flv webm],
    audio: %w[mp3 wav ogg aac]
  }
  
  # Get file extension
  def extension
    file.blob&.filename&.extension&.downcase
  end
  
  # Get file size in a human-readable format
  def size
    ActiveSupport::NumberHelper.number_to_human_size(file.blob&.byte_size || 0)
  end
  
  # Get file URL
  def url
    Rails.application.routes.url_helpers.rails_blob_path(file, only_path: true) if file.attached?
  end
  
  # Download URL
  def download_url
    Rails.application.routes.url_helpers.rails_blob_path(file, disposition: "attachment", only_path: true) if file.attached?
  end
  
  # Check if file is an image
  def image?
    FILE_TYPES[:image].include?(extension)
  end
  
  # Check if file is a document
  def document?
    FILE_TYPES[:document].include?(extension)
  end
  
  # Check if file is previewable
  def previewable?
    image? || document?
  end
  
  private
  
  def set_defaults
    self.uploaded_at ||= Time.current
    self.metadata ||= {}
    
    # Determine file type based on extension if not set
    unless self.file_type.present?
      extension = self.extension
      
      self.file_type = FILE_TYPES.find do |type, extensions|
        extensions.include?(extension)
      end&.first&.to_s || 'other'
    end
  end
  
  def extract_metadata
    return unless file.attached?
    
    # Basic metadata
    metadata = {
      filename: file.blob.filename.to_s,
      content_type: file.blob.content_type,
      byte_size: file.blob.byte_size,
      created_at: file.blob.created_at,
      checksum: file.blob.checksum
    }
    
    # Add image-specific metadata if it's an image
    if image? && file.blob.content_type.start_with?('image/')
      begin
        metadata[:width] = 0 # Placeholder for actual image width
        metadata[:height] = 0 # Placeholder for actual image height
      rescue StandardError => e
        Rails.logger.error("Error extracting image metadata: #{e.message}")
      end
    end
    
    # Update the metadata
    update_column(:metadata, metadata)
  end
end
