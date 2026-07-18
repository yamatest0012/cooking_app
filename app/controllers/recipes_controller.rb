class RecipesController < ApplicationController
   before_action :set_recipe, only: [:edit, :update, :destroy, :show]
  def index
    @recipes = Recipe.all
  end

  def new
    @recipe = Recipe.new
    @categories = Category.all
  end

  def create
    @recipe = Recipe.new(recipe_params)

    if @recipe.save
      redirect_to recipes_path, notice: "レシピを登録しました。"
    else
      @categories = Category.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @categories = Category.all
  end

  def show
  end

  def update

    if @recipe.update(recipe_params)
      redirect_to recipes_path, notice: "レシピを更新しました。"
    else
      @categories = Category.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy

    @recipe.destroy

    redirect_to recipes_path, notice: "レシピを削除しました。"
  end

  private

  def set_recipe
    @recipe = Recipe.find(params[:id]) 
  end
  def recipe_params
    params.require(:recipe).permit(:name, :description, :category_id, :image)
  end
end