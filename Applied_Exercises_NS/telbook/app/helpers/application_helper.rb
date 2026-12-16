module ApplicationHelper
  def page_title
    title = "Telbook"
    title = title + " - " + @page_title if @page_title
    title
  end

  def get_index
    page = params[:page].to_i
    if page == 0
      return 0
    else
      return 15 * (page - 1)
    end
  end
end
