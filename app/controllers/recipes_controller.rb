class RecipesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_recipe, only: %i[
    show edit update submit_for_review approve reject archive
  ]

  before_action :require_pm!, only: %i[
    new create edit update submit_for_review
  ]

  before_action :require_qc!, only: %i[
    approve reject
  ]

  before_action :require_recipe_reader!, only: %i[index show]

  def index
    @recipes =
      if current_user.qc?
        Recipe.in_review.order(updated_at: :desc)
      else
        Recipe.order(updated_at: :desc)
      end
  end

  def show; end

  def new
    @recipe = Recipe.new(status: "draft")
    @recipe.recipe_ingredients.build
  end

  def create
    @recipe = Recipe.new(
      recipe_params.merge(
        created_by: current_user,
        status: "draft"
      )
    )

    if @recipe.save
      audit!("create")
      redirect_to @recipe, notice: "Recipe created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    redirect_to @recipe, alert: "Only draft recipes can be edited" unless @recipe.draft?
  end

  def update
    snapshot_version!

    if @recipe.update(recipe_params)
      audit!("update")
      redirect_to @recipe, notice: "Recipe updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def submit_for_review
    @recipe.update!(status: "in_review")
    audit!("submit_for_review")
    redirect_to @recipe
  end

  def approve
    @recipe.update!(
      status: "active",
      approved_by: current_user,
      approved_at: Time.current
    )
    audit!("approve")
    redirect_to @recipe
  end

  def reject
    @recipe.update!(status: "draft")
    audit!("reject")
    redirect_to @recipe
  end

  def archive
    @recipe.update!(status: "archived")
    audit!("archive")
    redirect_to recipes_path
  end

  private

  def set_recipe
    @recipe = Recipe.find(params[:id])
  end

  def recipe_params
    params.require(:recipe).permit(
      :name,
      :product_type,
      recipe_ingredients_attributes: [
        :id, :name,
        :target_weight_g,
        :tolerance_min_g,
        :tolerance_max_g,
        :_destroy
      ]
    )
  end


  def require_pm!
    return if current_user&.pm?

    redirect_to root_path,
      alert: "Only Production Managers can manage recipes"
  end

  def require_qc!
    return if current_user&.qc?

    redirect_to root_path,
      alert: "Only QC can perform this action"
  end

  def require_recipe_reader!
    return if current_user&.pm? || current_user&.qc? || current_user&.admin?

    redirect_to root_path,
      alert: "You are not authorized to view recipes"
  end


  def snapshot_version!
    RecipeVersion.create!(
      recipe: @recipe,
      version: @recipe.version,
      created_by: current_user,
      diff_json: @recipe.as_json(include: :recipe_ingredients)
    )
    @recipe.increment!(:version)
  end

  def audit!(action)
    AuditLog.create!(
      entity_type: "Recipe",
      entity_id: @recipe.id,
      action: action,
      performed_by: current_user
    )
  end
end
