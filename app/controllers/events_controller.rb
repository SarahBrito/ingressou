class EventsController < ApplicationController
  before_action :set_event, only: %i[ show edit ]

  def index
    @events = Event.all
  end

  def show
  end

  def new
    @event = Event.new
    @event.build_address
    @categories = Category.order(:name)
  end

  def edit
  end

  def create
    @event = Event.new(event_params)
    @event.producer_id = current_user.id

    if @event.save
      redirect_to event_path(@event), notice: "Event created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @event = Event.find(params[:id])
    if @event.update(event_params)
      redirect_to event_path(@event), notice: "Status atualizado com sucesso."
    else
      @categories = Category.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  private
    def set_event
      @event = Event.find(params[:id])
    end

    def event_params
      params.require(:event).permit(
        :title,
        :description,
        :starts_at,
        :ends_at,
        :producer_id,
        :category_id,
        :status, # Ensure status is permitted
        :address_id,
        address_attributes: [
          :street,
          :number,
          :complement,
          :neighborhood,
          :city,
          :state,
          :zip_code
        ]
      )
    end
end
