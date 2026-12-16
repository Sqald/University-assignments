class Contact < ApplicationRecord
  belongs_to :member

  validates :content, presence: true, length: { maximum: 300, allow_blank: true }
end
