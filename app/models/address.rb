class Address < ApplicationRecord
  has_many :event, dependent: :nullify
end
