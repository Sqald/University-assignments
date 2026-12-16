class ContactsController < ApplicationController
  before_action :login_required

  def new
    @contact = Contact.new()
  end

  def create
    @contact = Contact.new(params[:contact])
    @contact.member = current_member
    if @contact.save
      redirect_to :root, notice: "お問い合わせを送信しました。"
    else
      @obj = @contact
      render "new"
    end
  end
end
