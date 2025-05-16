class LotsController < ApplicationController
  before_action :set_event
  before_action :set_lot, only: [ :edit, :update, :destroy ]

  def show
  end

  def new
    last_lot = @event.lots.order(ends_on: :desc).first
    @lot = @event.lots.build

    if last_lot&.ends_on.present?
      @lot.starts_on = last_lot.ends_on + 1.day
    end
  end

  def edit
  end

  def create
    @lot = @event.lots.build(lot_params)

    last_lot = @event.lots.order(ends_on: :desc).first
    @lot.parent = last_lot if last_lot.present?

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
      if @lot.children.any? && @lot.saved_change_to_ends_on?
        @child_lot = @lot.children.first
        @child_lot.update(starts_on: @lot.ends_on + 1.day)
      end

      respond_to do |format|
        format.html { redirect_to event_path(@event), notice: "Item was successfully updated." }
        format.turbo_stream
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
    params.require(:lot).permit(:price, :starts_on, :ends_on)
  end
end
