class AuditLog < ApplicationRecord
  belongs_to :performed_by, class_name: "User"

  validates :action, :entity_type, :entity_id, presence: true
end
