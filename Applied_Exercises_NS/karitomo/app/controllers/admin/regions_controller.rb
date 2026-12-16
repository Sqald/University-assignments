class Admin::RegionsController < Admin::Base
  def index
    @regions = Region.all
    @region = Region.new()
  end

  def create
    @region = Region.new(params[:region])
    @region.save
    redirect_to [:admin, :regions], notice: "地域を追加しました"
  end

  def destroy
    @region = Region.find_by(id: params[:id])
    @region.destroy
    redirect_to [:admin, :regions], notice: "地域を削除しました"
  end
end
