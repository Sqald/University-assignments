class FreeDatesMember < ApplicationRecord
  belongs_to :member
  belongs_to :free_date
end
