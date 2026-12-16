class Chat < ApplicationRecord
  belongs_to :member
  belongs_to :reservation

  validates :content, presence: true, length: { maximum: 100 ,allow_blank: true} 
end
