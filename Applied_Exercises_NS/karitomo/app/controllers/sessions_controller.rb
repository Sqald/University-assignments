class SessionsController < ApplicationController
  def create
    member = Member.find_by(email: params[:email])
    if member&.authenticate(params[:password])
      if member.is_banned
        flash.alert = "そのアカウントは管理者によって退会されています。" 
        redirect_to :root
        return
      else
        update_cookie(member.id) 
      end
    else
      flash.alert = "メールアドレスとパスワードが一致しません" 
      redirect_to :login
      return
    end
    redirect_to :root, alert: nil, notice: "ログインしました"
  end

  def destroy
    cookies.delete(:member_id)
    redirect_to :root
  end
end
