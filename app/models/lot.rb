class Lot < ApplicationRecord
  has_ancestry

  belongs_to :event
  has_one :child, class_name: "Lot", foreign_key: :parent_id
  belongs_to :parent, class_name: "Lot", optional: true
  validates  :price_cents, presence: true

  # Adiciona validação para garantir que a data final não seja anterior à data de início
  validates :ends_on, comparison: { greater_than_or_equal_to: :starts_on, message: "A data final não pode ser anterior à data de início." }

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
