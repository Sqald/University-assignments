class Review < ApplicationRecord
  belongs_to :reservation
  belongs_to :member

  validates :comment, length: { maximum: 100, allow_blank: true }
end
