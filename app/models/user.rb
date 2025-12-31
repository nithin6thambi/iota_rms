class User < ApplicationRecord
  devise :database_authenticatable, :trackable, :validatable
  validates :role, presence: true

  before_validation :set_uuid, on: :create

  enum :role, {
    admin: "admin",        # Production Manager
    qc: "qc",
    supervisor: "supervisor",
    operator: "operator",
    pm: "product_manager"
  }

  def full_name
    [first_name, last_name].compact.join(" ")
  end

  private

  def set_uuid
    self.uuid ||= SecureRandom.uuid
  end
end
