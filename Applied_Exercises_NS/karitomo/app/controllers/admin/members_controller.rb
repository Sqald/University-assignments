class Admin::MembersController < Admin::Base
  def index 
    @members = Member.page(params[:page]).per(15)
  end

  def show
    @member = Member.find_by(id: params[:id])
    unless @member
      redirect_to [:admin, :members]
      return
    end
  end

  def edit
    @member = Member.find_by(id: params[:id])
  end

  def ban
    @member = Member.find_by(id: params[:member_id])
    @member.is_banned = !@member.is_banned
    @member.save
    redirect_to [:admin, @member], notice: @member.is_banned ? "会員をBANしました。" : "会員のBANを解除しました。"
  end

  def update
    @member = Member.find_by(id: params[:id])
    temp = @member.special_member
    @member.assign_attributes(params[:member])
    if @member.save
      if (@member.special_member != temp) && (temp == false)
        redirect_to [:edit, :admin, @member], notice: "アカウント情報を更新しました。"
        return
      end
      redirect_to [:admin, @member], notice: "アカウント情報を更新しました。"
    else
      @obj = @member
      render "edit"
    end
  end 

  def search
    @members = Member.search(params[:q], params[:sex], params[:tag]).page(params[:page]).per(15)
    render "index"
  end
end
