class Admin::ContactsController < Admin::Base
  def index
    @contacts = Contact.all
  end
end
