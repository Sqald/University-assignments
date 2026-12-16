class ReservedDate < ApplicationRecord
  belongs_to :reservation
  belongs_to :member

  validates :date, presence: true ,uniqueness: { scope: :member, message: :already_reserved }
  validates :member, presence: true
  validates :reservation, presence: true

  validate do
    if !member.free_dates.find_by(free_hour: "#{date.hour}:00", weekday: date.wday)
      errors.add(:date, :already_reserved)
    elsif (date <= Time.current) 
      errors.add(:date, :already_reserved)
    end
  end

end
