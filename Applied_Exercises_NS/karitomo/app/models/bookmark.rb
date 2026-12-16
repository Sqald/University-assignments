class Bookmark < ApplicationRecord
  belongs_to :member, class_name: "Member", foreign_key: :member_id
  belongs_to :bookmarked, class_name: "Member", foreign_key: :bookmarked_id
end
