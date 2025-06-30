class EventsController < ApplicationController
  before_action :set_event, only: [ :show, :edit, :update ]
  before_action :load_categories

  def show
    @lots = @event.lots
  end

  def new
    @event = Event.new
    @event.build_address
  end

  def edit
  end

  def create
    @event = Event.new(event_params)
    @event.producer = current_user.producers.first

    if @event.save
      redirect_to producer_path(@event.producer), notice: "Evento criado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @event.update(event_params)
      redirect_to event_path(@event), notice: "Evento atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
    def set_event
      @event = Event.find(params[:id])
    end

    def load_categories
      @categories = Category.order(:name)
    end

    def event_params
      params.require(:event).permit(
        :title,
        :description,
        :starts_at,
        :ends_at,
        :producer_id,
        :category_id,
        :status,
        :address_id,
        :tickets_quantity,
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
