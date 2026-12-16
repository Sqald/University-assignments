class Admin::TagsController < Admin::Base
  def index
    @tags = Tag.all
    @tag = Tag.new()
  end

  def create
    @tag = Tag.new(params[:tag])
    @tag.save
    redirect_to [:admin, :tags], notice: "タグを追加しました"
  end

  def destroy
    @tag = Tag.find_by(id: params[:id])
    @tag.destroy
    redirect_to [:admin, :tags], notice: "タグを削除しました"
  end
end
