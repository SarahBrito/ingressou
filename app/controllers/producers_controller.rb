class ProducersController < ApplicationController
  before_action :authenticate_user!

  def show
    @producer = current_user.producers.first
  end

  def new
    @producer = current_user.producers.build
  end

  def create
    @producer = current_user.producers.build(producer_params)
    if @producer.save
      redirect_to @producer, notice: "Producer created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def producer_params
    params.require(:producer).permit(:name, :description, :website, :social_media)
  end
end
