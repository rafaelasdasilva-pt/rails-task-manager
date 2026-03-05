class TasksController < ApplicationController
  def index
    @tasks = Task.all
  end

  def show
    @task = Task.find(params[:id])
  end

  def new
    @task = Task.new # mostra a página com o formulário vazio
  end

  def create
    @task = Task.new(task_params)
    @task.save
    # Após salvar, vai para a página da tarefa
      redirect_to task_path(@task)
  end

  def edit
    @task = Task.find(params[:id]) # mostra a página da task
  end

  def update
    @task = Task.find(params[:id])
    @task.update(task_params)
    # Após actualizar, vai para a página da tarefa
    redirect_to task_path(@task)
  end

  def destroy
    @task = Task.find(params[:id])
    @task.destroy
  end

  private

  def task_params
    # Segurança: permite apenas que estes campos sejam enviados
    params.require(:task).permit(:title, :details, :completed)
  end
end
