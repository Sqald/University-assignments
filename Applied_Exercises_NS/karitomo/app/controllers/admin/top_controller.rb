class Admin::TopController < Admin::Base
  before_action :admin_login_required

  def index 
    @admin = current_admin
  end

  def analysis
    @members = Member.all
    @reservations = Reservation.all
    @tags = Tag.all
    @reports = Report.all
    @contacts = Contact.all
    @regions = Region.all
    @reviews = Review.all
    @reserved_dates = ReservedDate.all
  end

  def blocks
    @blocks = BlockedMember.all
  end
end
