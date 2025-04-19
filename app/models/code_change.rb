class CodeChange < ApplicationRecord
  belongs_to :admin_user

  # Validations
  validates :path, presence: true
  validates :change_type, presence: true, inclusion: { in: %w[create update] }

  # Scopes
  scope :recent, -> { order(created_at: :desc) }
  scope :by_admin, ->(admin_id) { where(admin_user_id: admin_id) }
  scope :by_path, ->(path) { where("path LIKE ?", "%#{path}%") }

  # Methods
  def diff
    return nil if previous_content.nil? || new_content.nil?
    Diffy::Diff.new(previous_content, new_content).to_s(:html)
  end

  def file_extension
    File.extname(path).delete(".")
  end

  def file_type
    case file_extension
    when "rb"
      "Ruby"
    when "js"
      "JavaScript"
    when "css", "scss"
      "Stylesheet"
    when "erb"
      "ERB Template"
    when "yml", "yaml"
      "YAML"
    else
      "Text"
    end
  end
end
