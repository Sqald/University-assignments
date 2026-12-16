class MembersController < ApplicationController
  before_action :login_required, except: [:index]

  def index 
    @members = Member.special(current_member).page(params[:page]).per(15)
  end

  def show
    @member = Member.special(current_member).find_by(id: params[:id])
    unless @member
      redirect_to :members
      return
    end
  end

  def del_block
    @member = Member.find_by(id: params[:member_id])
    @block = BlockedMember.find_by(
      member: current_member,
      blocked: @member
    )
    if @block.present?
      @block.destroy
      redirect_to [:blocked_users, :account], notice: "ブロックを解除しました。"
    else
      redirect_to [:blocked_users, :account], alert: "ブロックの解除に失敗しました."
    end
  end

  def add_bookmark
    @member = Member.special(current_member).find_by(id: params[:member_id])
    @bookmark = Bookmark.new(
      member: current_member,
      bookmarked: @member
    )
    if @bookmark.save
      redirect_to @member, notice: "ブックマークしました。"
    else
      redirect_to @member, alert: "ブックマークに失敗しました。"
    end
  end

  def del_bookmark
    @member = Member.special(current_member).find_by(id: params[:member_id])
    @bookmark = Bookmark.find_by(
      member: current_member,
      bookmarked: @member
    )
    if @bookmark.destroy
      redirect_to @member, notice: "ブックマークを解除しました。"
    else
      redirect_to @member, alert: "ブックマークの解除に失敗しました。"
    end
  end

  def search
    @members = Member.special(current_member).search(params[:q], params[:sex], params[:tag]).page(params[:page]).per(15)
    render "index"
  end
end
