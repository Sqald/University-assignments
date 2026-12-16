class AccountsController < ApplicationController
  before_action :login_required, except: [:login, :new_edit ,:new, :create]

  def show
    @member = current_member
  end

  def new
    @member = Member.new(sex: 1)
  end

  def edit
    @member = current_member
  end

  def new_edit
    @member = Member.new(params[:account])
    @member.sex = 1
    @member.name = "new"
    @member.comment = "new"
    @member.birthday = "1980-01-01"
    if @member.valid?
      @member = Member.new(params[:account])
      @member.sex = 1
      @member.birthday = Date.current - 18.years
      render "edit"
    else
      @obj = @member
      render "new"
    end
  end

  def create
    @member = Member.new(params[:account])
    if @member.save
      update_cookie(@member.id)
      redirect_to :root, notice: "会員登録が完了しました。"
    else
      @obj = @member
      render "new"
    end
    
  end

  def update
    @member = current_member
    @member_hash = params[:account]
    @free_dates = params[:free_dates]
    @member_hash.delete(:free_dates)
    @member.free_dates.destroy_all
    @member.assign_attributes(@member_hash)
    @free_dates&.each do | free |
      split = free.split(",")
      @member.free_dates << FreeDate.find_by(free_hour: "#{split[0]}:00", weekday: split[1])
    end
    if @member.save
      redirect_to :account, notice: "アカウント情報を更新しました。"
    else
      @obj = @member
      render "edit"
    end
  end

  def login
  end

  def blocked_users
    @blocked = BlockedMember.where(member: current_member)
  end

  def bookmarks
    @bookmarks = Bookmark.where(member: current_member)
  end
end
