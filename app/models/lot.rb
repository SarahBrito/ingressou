class Lot < ApplicationRecord
  has_ancestry

  belongs_to :event
  has_one :child, class_name: "Lot", foreign_key: :parent_id
  belongs_to :parent, class_name: "Lot", optional: true
  validates  :price_cents, presence: true

  monetize :price_cents, as: :price, with_model_currency: :currency

  scope :active, -> { where(status: "active") }

  before_save :set_active_if_first

  def active?
    status == "active"
  end

  private

  def set_active_if_first
    if event.lots.none?(&:active?) && self.status != "active"
      self.status = "active"
    end
  end
end
