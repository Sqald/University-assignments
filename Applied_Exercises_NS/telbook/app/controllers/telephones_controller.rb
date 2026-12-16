class TelephonesController < ApplicationController
  before_action :find_friend

  private def find_friend
    @friend = Friend.find(params[:friend_id])
  end

  def index
    @telephones = @friend.telephones
    @new_telephone = Telephone.new()
  end

  def create
    @new_telephone = Telephone.new(params[:telephone])
    @new_telephone.friend = @friend
    if @new_telephone.save
      redirect_to [@friend, :telephones], notice: "#{@friend.name}さんの電話番号を追加しました。"
    else
      @telephones = @friend.telephones
      render "index"
    end
  end

  def destroy
    @telephone = Telephone.find(params[:id])
    @telephone.destroy
    redirect_to [@friend, :telephones], notice: "電話番号を削除しました。"
  end
end
