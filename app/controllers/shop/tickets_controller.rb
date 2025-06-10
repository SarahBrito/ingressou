class TicketsController < ApplicationController
  def create
  end

  private

  def ticket_params
    params.fetch(:ticket, {})
  end
end
