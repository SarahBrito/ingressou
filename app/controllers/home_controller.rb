class HomeController < ApplicationController
  def index
    @events = Event.where(status: :published)
    .where("ends_at >= ?", Time.current)
    .joins(:lots)
    .merge(Lot.where(status: :active))
    .distinct
  end
end
