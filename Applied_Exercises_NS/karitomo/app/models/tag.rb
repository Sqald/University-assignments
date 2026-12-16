class Tag < ApplicationRecord
  has_many :tags_member, dependent: :destroy
end
