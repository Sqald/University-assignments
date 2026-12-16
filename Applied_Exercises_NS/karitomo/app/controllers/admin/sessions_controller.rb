class Admin::SessionsController < Admin::Base
  def create
    admin = Admin.find_by(name: params[:name])
    if admin&.authenticate(params[:password])
        admin_update_cookie(admin.id) 
    else
      flash.alert = "IDとパスワードが一致しません" 
      redirect_to [:admin, :root]
      return
    end
    redirect_to [:admin, :root], alert: nil, notice: "ログインしました"
  end

  def destroy
    cookies.delete(:admin_id)
    redirect_to :root
  end
end
