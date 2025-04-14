class Category < ApplicationRecord
  has_many :event, dependent: :destroy
end
