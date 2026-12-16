class ApplicationController < ActionController::Base
  before_action :update_expration_time

  # ヘルパーメソッド AND 共通アクション
  private def current_member
    Member.find_by(id: cookies.signed[:member_id]) if cookies.signed[:member_id] && Member.find_by(id: cookies.signed[:member_id]).is_banned == false
  end
  helper_method :current_member

  private def update_expration_time
    update_cookie(cookies.signed[:member_id]) if cookies.signed[:member_id]
  end

  private def update_cookie(member_id)
    cookies.signed[:member_id] = {value: member_id, expires: 1.day.from_now} 
  end

  private def get_weekday(wday)
    weekday = %w[日 月 火 水 木 金 土]
    weekday[wday.to_i]
  end
  helper_method :get_weekday

  private def get_freedate(member, date, time)
    if !member.free_dates.find_by(free_hour: "#{time}:00", weekday: date.wday)
      return "-"
    elsif (date == Date.current) && (time <= Time.current.hour) 
      return "-"
    elsif member.reserved_dates.find_by(date: Time.new(date.year, date.month, date.day, time, 0, 0))
      return "×"
    else
      return "○"
    end
  end
  helper_method :get_freedate

  # エラー系
  class LoginRequired < StandardError; end
  class Forbidden < StandardError; end

  if Rails.env.production? || ENV["RESCUE_EXCEPTIONS"]
    rescue_from StandardError, with: :rescue_internal_server_error
    rescue_from ActiveRecord::RecordNotFound, with: :rescue_not_found
    rescue_from ActionController::ParameterMissing, with: :rescue_bad_request 
  end

  rescue_from LoginRequired, with: :rescue_login_required
  rescue_from Forbidden, with: :rescue_forbidden

  private def login_required
    raise LoginRequired unless current_member
  end

  private def rescue_bad_request(exception)
    render "errors/bad_request", status: 400,
      formats: [:html]
  end

  private def rescue_login_required(exception)
    flash[:alert] = "ログインしてください"
    render "accounts/login", status: 401,
      formats: [:html]
    flash[:alert] = nil
  end

  private def rescue_forbidden(exception)
    render "errors/forbidden", status: 403,
      formats: [:html]
  end

  private def rescue_not_found(exception)
    render "errors/not_found", status: 404,
      formats: [:html]
  end

  private def rescue_internal_server_error(exception)
    render "errors/internal_server_error", status: 500,
      formats: [:html]
  end
end
