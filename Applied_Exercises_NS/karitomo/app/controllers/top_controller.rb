class TopController < ApplicationController
  def index 
    @member = current_member
    @special = Member.special(current_member).active.sample(1).first
  end

  def zoom
    if cookies[:zoom] == "1"
      cookies[:zoom] = {value: 0, expires: 1.day.from_now} 
    else
      cookies[:zoom] = {value: 1, expires: 1.day.from_now} 
    end
    redirect_to :root
  end
end
