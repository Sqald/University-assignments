class TagsMember < ApplicationRecord
  belongs_to :tag
  belongs_to :member
end
