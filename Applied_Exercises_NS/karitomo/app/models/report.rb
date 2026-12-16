class Report < ApplicationRecord
  belongs_to :reservation

  validates :content, presence: true, length: { maximum: 300, allow_blank: true }
end
