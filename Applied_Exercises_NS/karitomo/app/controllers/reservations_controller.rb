class ReservationsController < ApplicationController
  before_action :login_required

  def index
    @reservations = current_member.reservations.order(meeting_at: :desc)
    @reservationed = current_member.reservationed.order(meeting_at: :desc)
  end
  
  def show
    @reservation = current_member.reservations.find_by(id: params[:id]) || current_member.reservationed.find_by(id: params[:id])
    unless @reservation
      redirect_to :root, alert: "予約が見つかりませんでした。"
      return
    end
    @rent = @reservation.rent
    @member = @reservation.member
    @blocked = BlockedMember.find_by(member: current_member,blocked: @member)
    @review = Review.find_by(reservation: @reservation)
    unless @review
      @review = Review.new()
    end
  end

  def new
    @member = Member.find(params[:member_id])
    @reservation = Reservation.new()
  end

  def confirm
    @member = Member.find(params[:member_id])
    @reservation = Reservation.new(params[:reservation])
    @reservation.rent = @member
    @reservation.member = current_member
    @reservation.status = 0
    if @reservation.valid?
      (0...@reservation.hours).each do | hour |
        @reserved_date = ReservedDate.new(date: (@reservation.meeting_at + hour.hours).change(min: 0, sec: 0), reservation: @reservation, member: @member)
        unless @reserved_date.valid?
          @obj = @reserved_date
          render "new"
          return
        end
      end
      render "confirm"
    else
      @obj = @reservation
      render "new"
    end
  end

  def create
    @member = Member.find(params[:member_id])
    @reservation = Reservation.new(params[:reservation])
    @reservation.rent = @member
    @reservation.member = current_member
    @reservation.status = 0
    if @reservation.save
      (0...@reservation.hours).each do | hour |
        @reserved_date = ReservedDate.new(date: (@reservation.meeting_at + hour.hours).change(min: 0, sec: 0), reservation: @reservation, member: @member)
        unless @reserved_date.save
          @reservation.delete
          @obj = @reserved_date
          render "new"
          return
        end
      end
      redirect_to @reservation, notice: "予約が完了しました。"
    else
      @obj = @reservation
      render "new"
    end
  end

  def ok
    @reservation = current_member.reservations.find_by(id: params[:reservation_id]) || current_member.reservationed.find_by(id: params[:reservation_id])
    if @reservation.status == 0
      @reservation.status = 7
      if @reservation.save 
        redirect_to @reservation, notice: "予約をOKにしました。"
        return
      else
        redirect_to @reservation, alert: "承認に失敗しました。"
        return
      end
    else
        redirect_to @reservation, alert: "承認に失敗しました。"
        return
    end
  end

  def ng
    @reservation = current_member.reservations.find_by(id: params[:reservation_id]) || current_member.reservationed.find_by(id: params[:reservation_id])
    if @reservation.status == 0
      @reservation.status = 2
      if @reservation.save 
        @reservation.reserved_dates.destroy_all
        redirect_to @reservation, notice: "予約をNGにしました。"
        return
      else
        redirect_to @reservation, alert: "承認に失敗しました。"
        return
      end
    else
        redirect_to @reservation, alert: "承認に失敗しました。"
        return
    end
  end

  def pay
    @reservation = current_member.reservations.find_by(id: params[:reservation_id]) || current_member.reservationed.find_by(id: params[:reservation_id])
    if @reservation.status == 7
      @reservation.status = 1
      if @reservation.save 
        redirect_to @reservation, notice: "決済を完了しました。"
        return
      else
        redirect_to @reservation, alert: "決済に失敗しました。"
        return
      end
    else
        redirect_to @reservation, alert: "決済に失敗しました。"
        return
    end
  end

  def cancel
    @reservation = current_member.reservations.find_by(id: params[:reservation_id]) || current_member.reservationed.find_by(id: params[:reservation_id])
    if (@reservation.status == 1 && current_member == @reservation.rent) || (@reservation.status == 0 && current_member == @reservation.member)
      @reservation.status = 5
      if @reservation.save
        @reservation.reserved_dates.destroy_all
        redirect_to :reservations, notice: "予約をキャンセルしました。"
        return
      else
        redirect_to @reservation, alert: "キャンセルに失敗しました。"
        return
      end
    else
        redirect_to @reservation, alert: "キャンセルに失敗しました。"
        return
    end
  end

  def add_block
    @reservation = current_member.reservations.find_by(id: params[:reservation_id]) || current_member.reservationed.find_by(id: params[:reservation_id])
    @member = @reservation.member
    @block = BlockedMember.new(
      member: current_member,
      blocked: @member
    )
    if @block.save && @reservation.rent == current_member
      redirect_to [:blocked_users, :account], notice: "ブロックしました。"
    else
      redirect_to @reservation, alert: "ブロックに失敗しました."
    end
  end

  def chats
    @reservation = current_member.reservations.find_by(id: params[:id]) || current_member.reservationed.find_by(id: params[:id])
  end

  def chat_send
    @reservation = current_member.reservations.find_by(id: params[:id]) || current_member.reservationed.find_by(id: params[:id])
    @content = params[:content]
    @chat = Chat.new(
      content: @content,
      member: current_member,
      reservation: @reservation
    )
    if @chat.save
      redirect_to [:chats, @reservation], notice: "送信しました。"
    else
      redirect_to [:chats, @reservation], alert: "文字長は1文字以上100文字以内にしてください。"
    end
  end


end
