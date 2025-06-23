module Shop
  class OrdersController < ApplicationController
    before_action :set_event, only: [ :checkout, :process_checkout ]
    before_action :set_lot, only: [ :checkout, :process_checkout ]
    def checkout
      @order = Order.new(event: @event)
      @tickets_available =  @event.tickets_available
    end

    def process_checkout
      @order = Order.new(order_params)
      @order.event = @event

      if @order.save
        redirect_to shop_checkout_path(@event), notice: "Pedido criado com sucesso."
      else
        flash.now[:alert] = "Erro ao criar pedido."
        render :checkout
      end
    end

    private

    def set_event
      @event = Event.find(params[:id])
    end

    def set_lot
      @lot = @event.lots.find_by(status: :active)
    end

    def order_params
      params.require(:order).permit(:quantity)
    end
  end
end
