class RecipeVersion < ApplicationRecord
  belongs_to :recipe
  belongs_to :created_by, class_name: "User"

  validates :version, presence: true
  validates :diff_json, presence: true
end
