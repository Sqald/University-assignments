class BlockedMember < ApplicationRecord
  belongs_to :member, class_name: "Member", foreign_key: :member_id
  belongs_to :blocked, class_name: "Member", foreign_key: :blocked_id

  validates :blocked, presence: true, uniqueness: { scope: :member, message: :already_blocked }
end
