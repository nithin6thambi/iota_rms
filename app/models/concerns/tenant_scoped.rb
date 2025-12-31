# app/models/concerns/tenant_scoped.rb
module TenantScoped
  extend ActiveSupport::Concern

  included do
    belongs_to :organization
    default_scope { where(organization_id: Current.organization.id) if Current.organization }

    before_validation :assign_organization
  end

  private

  def assign_organization
    self.organization_id ||= Current.organization&.id
  end
end
