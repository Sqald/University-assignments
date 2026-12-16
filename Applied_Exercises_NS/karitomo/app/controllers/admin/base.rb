class Admin::Base < ApplicationController
  before_action :logout_member

  private def logout_member
    cookies.delete(:member_id)
  end
  
  private def current_admin
    Member.find_by(id: cookies.signed[:admin_id]) if cookies.signed[:admin_id]
  end
  helper_method :current_admin

  private def admin_update_cookie(admin_id)
    cookies.signed[:admin_id] = {value: admin_id, expires: 1.day.from_now} 
  end

  private def admin_login_required
    raise AdminLoginRequired unless current_admin
  end

  class AdminLoginRequired < StandardError; end

  rescue_from AdminLoginRequired, with: :admin_rescue_login_required

  private def admin_rescue_login_required(exception)
    flash[:alert] == nil ? flash[:alert] = "ログインしてください" : flash[:alert] = flash[:alert]
    render "admin/top/login", status: 401,
      formats: [:html]
  end
end