class FriendsController < ApplicationController
  before_action :find_friend, only: [:edit, :update, :destroy]

  private def find_friend
    @friend = Friend.find(params[:id])
  end

  def index
    @friends = Friend.order("id").page(params[:page]).per(15)
  end

  def new
    @friend = Friend.new()
    render "form"
  end

  def edit
    render "form"
  end

  def create
    @friend = Friend.new(params[:friend])
    if @friend.save
      redirect_to :root, notice: "お友達を登録しました。"
    else
      render "form"
    end
  end

  def update
    @friend.assign_attributes(params[:friend])
    if @friend.save
      redirect_to :root, notice: "お友達の情報を更新しました。"
    else
      render "form"
    end
  end

  def destroy
    @friend.destroy
    redirect_to :root, notice: "お友達を削除しました。"
  end
end
