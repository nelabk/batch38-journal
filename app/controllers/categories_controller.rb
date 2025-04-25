class CategoriesController < ApplicationController
before_action :authenticate_user!
before_action :set_id, only: %i[show edit update destroy]
rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
rescue_from ActiveRecord::InvalidForeignKey, with: :invalid_foreign_key

  def index
    @categories = current_user.categories
  end

  def new
    @category = Category.new
  end

  def create
    @category = Category.new(category_params)
    @category.user = current_user

    if @category.save
      redirect_to @category, notice: "Category #{@category.category_name} saved successfully."
    else
      puts @category.errors.full_messages
      flash[:alert] = 'Failed to save category.'
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @task = @category.tasks.build
  end

  def edit; end

  def update

     if @category.update(category_params)
      redirect_to @category, notice: "Category has been updated."
     else
      flash[:alert] = 'Failed to update category.'
      render :edit, status: :unprocessable_entity
     end
  end

  def destroy
    @category.destroy
    redirect_to root_path, status: :see_other, notice: "Article has been deleted."
  end

private

    def category_params
      params.require(:category).permit(:category_name, :description)
    end

    def set_id
      @category = Category.find(params[:id])
    end

    def record_not_found
      redirect_to categories_path, alert: "Record does not exist."
    end

    def invalid_foreign_key
      redirect_to categories_path, alert: "Unable to delete category. Still referenced from tasks."
    end
end
