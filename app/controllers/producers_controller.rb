class ProducersController < ApplicationController
  before_action :authenticate_user!

  # GET /producers
  def index
  end

  # GET /producers/1
  def show
    @producer = current_user.producers.first
  end

  # GET /producers/new
  def new
    @producer = current_user.producers.build
  end

  # GET /producers/1/edit
  def edit
  end

  # POST /producers
  def create
    @producer = current_user.producers.build(producer_params)
    if @producer.save
      redirect_to @producer, notice: "Producer created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /producers/1
  def update
  end

  # DELETE /producers/1
  def destroy
  end

  private

  def producer_params
    params.require(:producer).permit(:name, :description, :website, :social_media)
  end
end
