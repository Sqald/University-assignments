class ReportsController < ApplicationController
  def new
    @reservation = current_member.reservations.find_by(id: params[:reservation_id]) || current_member.reservationed.find_by(id: params[:reservation_id])
    @name = @reservation.member == current_member ? @reservation.rent.name : @reservation.member.name
    @report = Report.new()
  end

  def create
    @reservation = current_member.reservations.find_by(id: params[:reservation_id]) || current_member.reservationed.find_by(id: params[:reservation_id])
    @name = @reservation.member == current_member ? @reservation.rent.name : @reservation.member.name
    @report = Report.new(params[:report])
    @report.reservation = @reservation
    if @report.save
      redirect_to @reservation, notice: "通報を受け付けました。"
    else
      @obj = @report
      render "new"
    end
  end
end
