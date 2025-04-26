class Producer < ApplicationRecord
  belongs_to :user
  has_many :events, dependent: :destroy
end

# == Schema Information
#
# Table name: producers
#
#  id           :integer          not null, primary key
#  user_id      :integer          not null
#  name         :string           not null
#  description  :text
#  website      :string
#  social_media :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
# Indexes
#
#  index_producers_on_user_id  (user_id)
#
