class KittensController < ApplicationController
  before_action :set_kitten, only: %i[show edit update destroy]

  def index
    @kittens = Kitten.order(:id)
    respond_to do |format|
      format.html
      format.json { render json: @kittens }
    end
  end

  def show
    respond_to do |format|
      format.html
      format.json { render json: @kitten }
    end
  end

  def new
    @kitten = Kitten.new
  end

  def create
    @kitten = Kitten.new(kitten_params)
    if @kitten.save
      redirect_to @kitten, notice: "Congrats! You added a new kitten: #{@kitten.name}."
    else
      flash.now[:alert] = "Your form is busted. Fix the errors and try again."
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @kitten.update(kitten_params)
      redirect_to @kitten, notice: "Nicely done! #{@kitten.name} has been updated."
    else
      flash.now[:alert] = "Your form is busted. Fix the errors and try again."
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @kitten.destroy
    redirect_to kittens_path, notice: "RIP #{@kitten.name}. Kitten deleted."
  end

  private

  def set_kitten
    @kitten = Kitten.find(params[:id])
  end

  def kitten_params
    params.expect(kitten: [ :name, :age, :cuteness, :softness ])
  end
end
