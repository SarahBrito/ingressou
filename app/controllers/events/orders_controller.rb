module Events
  class OrdersController < ApplicationController
    before_action :set_event

    def index
      @orders = @event.orders
    end

    private

    def set_event
      @event = Event.find(params[:event_id])
    end

    def set_order
      @order = Order.find(params[:id])
    end

    def order_params
      params.require(:order).permit(:status, :amount, :quantity)
    end
  end
end
