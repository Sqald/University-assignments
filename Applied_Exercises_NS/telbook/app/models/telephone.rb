class Telephone < ApplicationRecord
  belongs_to :friend

  validates :number, presence: true,
    format: { with: /\A[0-9()-]{8,20}\z/, allow_blank: true},
    uniqueness: true
end
