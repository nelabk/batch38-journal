class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_category, except: [:today]
  before_action :set_task, only: %i[show edit update destroy]
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  def index
   @tasks = @category.tasks

  end

  def create
    @task = @category.tasks.build(task_params)

    if @task.save
      redirect_to category_path(@category), notice: "Comment saved successfully."
    else
      flash[:alert] = 'Failed to save task.'
      render "categories/show", status: :unprocessable_entity
    end
  end

  def show; end

  def edit; end

  def update

    if @task.update(task_params)
      redirect_to category_path(@category), notice: "Task has been updated."
    else
      flash[:alert] = 'Failed to update task.'
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy

    @task.destroy
    redirect_to category_path(@category), status: :see_other, notice: "Task has been deleted."
  end

  def today
    @tasks_for_today = Task.joins(:category).where(categories: { user_id: current_user.id }, due_date: Date.today)
  end

  private

  def task_params
    params.require(:task).permit(:task_name, :description, :due_date)
  end

  def set_category
    @category = Category.find(params[:category_id])
  end

  def set_task
    @task = @category.tasks.find(params[:id])
  end

  def record_not_found
    redirect_to categories_path, alert: "Record does not exist."
  end
end
