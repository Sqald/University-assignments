class Admin::ReservationsController < Admin::Base
  def index
    @member = Member.find_by(id: params[:member_id])
    @reservations = @member.reservations.order(meeting_at: :desc)
    @reservationed = @member.reservationed.order(meeting_at: :desc)
  end
  
  def show
    @reservation = Reservation.find_by(id: params[:id])
    unless @reservation
      redirect_to :root, alert: "予約が見つかりませんでした。"
      return
    end
    @rent = @reservation.rent
    @member = @reservation.member
    @blocked = BlockedMember.find_by(member: @member,blocked: @member)
    @review = Review.find_by(member: @member, reservation: @reservation)
    unless @review
      @review = Review.new()
    end
  end

  def cancel
    @reservation = Reservation.find_by(id: params[:reservation_id])
    @reservation.status = 6
    if @reservation.save
      @reservation.reserved_dates.destroy_all
      redirect_to [:admin, @reservation], notice: "予約をキャンセルしました。"
      return
    else
      redirect_to [:admin, @reservation], alert: "キャンセルに失敗しました。"
      return
    end
  end

  def chats
    @reservation = Reservation.find_by(id: params[:id])
  end
end
