class ReviewsController < ApplicationController
  before_action :login_required 

  def create
    @review = Review.find_by(member: current_member, reservation: @reservation) ? Review.find_by(member: current_member, reservation: @reservation) : Review.new(params[:review])
    @review.member = current_member
    @reservation = current_member.reservations.find_by(id: params[:reservation_id]) || current_member.reservationed.find_by(id: params[:reservation_id])
    @rent = @reservation.rent
    @member = @reservation.member
    @blocked = BlockedMember.find_by(member: current_member,blocked: @member)
    @review.reservation = @reservation
    if @review.save
      redirect_to @review.reservation, notice: "評価を追加しました。"
    else
      @obj = @review
      @reservation 
      render "reservations/show"
    end
  end

  def update
    @reservation = current_member.reservations.find_by(id: params[:reservation_id]) || current_member.reservationed.find_by(id: params[:reservation_id])
    @review = Review.find_by(member: current_member, reservation: @reservation)
    @review.assign_attributes(params[:review])
    @rent = @reservation.rent
    @member = @reservation.member
    @blocked = BlockedMember.find_by(member: current_member,blocked: @member)
    if @review.save
      redirect_to @review.reservation, notice: "コメントを更新しました。"
    else
      @obj = @review
      render "reservations/show"
    end
  end
end
