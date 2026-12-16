class Admin::ReportsController < Admin::Base
  def index
    @reports = Report.all
  end
end
