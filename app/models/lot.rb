class Lot < ApplicationRecord
  has_ancestry orphan_strategy: :adopt

  belongs_to :event
  belongs_to :parent, class_name: "Lot", optional: true
  validates :price_cents, :starts_on, :ends_on, presence: true

  validates :ends_on, comparison: { greater_than_or_equal_to: :starts_on, message: "A data final não pode ser anterior à data de início." }

  monetize :price_cents, as: :price, with_model_currency: :currency

  enum :status, { active: "active", inactive: "inactive" }, default: "inactive"

  before_validation :set_active_if_first, on: :create

  private

  def set_active_if_first
    self.status = "active"  unless event.lots.exists?
  end
end
