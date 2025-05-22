class LotsController < ApplicationController
  before_action :set_event
  before_action :set_lot, only: [ :edit, :update, :destroy ]

  def show
  end

  def new
    last_lot = @event.lots.order(ends_on: :desc).first
    @lot = @event.lots.build
    @lot.starts_on = last_lot.ends_on + 1.day if last_lot.present?
  end

  def edit
  end

  def create
    @lot = @event.lots.build(lot_params)

    last_lot = @event.lots.order(ends_on: :desc).first
    @lot.parent = last_lot if last_lot.present?

    if @lot.save
      respond_to do |format|
        format.html { redirect_to event_path(@event), notice: "Lote criado com sucesso." }
        format.turbo_stream { flash.now[:notice] = "Lote criado com sucesso." }
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @lot.assign_attributes(**lot_params)

    if @lot.save
      if @lot.has_children?
        @lot.children.update(starts_on: @lot.ends_on + 1.day)
      end

      respond_to do |format|
        format.html { redirect_to event_path(@event), notice: "Lote atualizado com sucesso." }
        format.turbo_stream
      end
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @lot.destroy

    respond_to do |format|
      format.html { redirect_to event_path(@event), notice: "Lote deletado com sucesso." }
      format.turbo_stream { flash.now[:notice] = "Lote deletado com sucesso." }
    end
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def set_lot
    @lot = @event.lots.find(params[:id])
  end

  def lot_params
    params.require(:lot).permit(:price, :starts_on, :ends_on)
  end
end
