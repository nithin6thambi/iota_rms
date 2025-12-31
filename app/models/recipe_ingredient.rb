class RecipeIngredient < ApplicationRecord
  belongs_to :recipe

  validates :name, presence: true
  validates :target_weight_g, presence: true
  validates :tolerance_min_g, presence: true
  validates :tolerance_max_g, presence: true

  validate :tolerance_range

  private

  def tolerance_range
    return if tolerance_min_g.nil? || tolerance_max_g.nil?
    errors.add(:base, "Tolerance min > max") if tolerance_min_g > tolerance_max_g
  end
end
