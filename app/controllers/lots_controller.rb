class LotsController < ApplicationController
  before_action :check_active_lot, only: %i[ index show ]
  before_action :set_event
  before_action :set_lot, only: [ :edit, :update, :destroy ]

  def index
  end

  def show
  end

  def new
    @lot = @event.lots.build
  end

  def edit
  end

  def create
    @lot = @event.lots.build(lot_params)

    if @lot.save
      respond_to do |format|
        format.html { redirect_to event_path(@event), notice: "Item was successfully created." }
        format.turbo_stream { flash.now[:notice] = "Item was successfully created." }
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @lot.update(lot_params)
      respond_to do |format|
        format.html { redirect_to event_path(@event), notice: "Item was successfully updated." }
        format.turbo_stream { flash.now[:notice] = "Item was successfully updated." }
      end
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @lot.destroy

    respond_to do |format|
      format.html { redirect_to event_path(@event), notice: "Date was successfully destroyed." }
      format.turbo_stream { flash.now[:notice] = "Date was successfully destroyed." }
    end
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_lot
    @lot = @event.lots.find(params[:id])
  end

    # Only allow a list of trusted parameters through.
    def lot_params
      params.require(:lot).permit(:price_cents, :starts_on, :ends_on)
    end
end
