class Recipe < ApplicationRecord
  belongs_to :created_by, class_name: "User"
  belongs_to :approved_by, class_name: "User", optional: true

  has_many :recipe_ingredients, dependent: :destroy
  has_many :recipe_versions, dependent: :destroy

  accepts_nested_attributes_for :recipe_ingredients, allow_destroy: true

  enum :status, {
    draft: "draft",
    in_review: "in_review",
    active: "active",
    archived: "archived"
  }

  validates :name, :product_type, :status, presence: true

  def editable_by_production?
    draft?
  end

  def approvable_by_qc?
    in_review?
  end
end
