class Address < ApplicationRecord
end

# == Schema Information
#
# Table name: addresses
#
#  id           :integer          not null, primary key
#  street       :string           not null
#  number       :string
#  complement   :string
#  neighborhood :string
#  city         :string           not null
#  state        :string           not null
#  zip_code     :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
