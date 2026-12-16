class RegionsMember < ApplicationRecord
  belongs_to :region
  belongs_to :member
end
