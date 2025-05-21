class Lot < ApplicationRecord
  has_ancestry

  belongs_to :event
  has_one :child, class_name: "Lot", foreign_key: :parent_id
  belongs_to :parent, class_name: "Lot", optional: true
  validates  :price_cents, :starts_on, :ends_on, presence: true

  validates :ends_on, comparison: { greater_than_or_equal_to: :starts_on, message: "A data final não pode ser anterior à data de início." }

  monetize :price_cents, as: :price, with_model_currency: :currency

  enum :status, { active: "active", inactive: "inactive" }, default: "inactive"

  before_save :set_active_if_first

  private

  def set_active_if_first
    if event.lots.none?(&:active?) && self.status != "active"
      self.status = "active"
    end
  end
end
