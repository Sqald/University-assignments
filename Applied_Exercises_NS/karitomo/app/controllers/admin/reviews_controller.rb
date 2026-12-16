class Admin::ReviewsController < Admin::Base
  def index
    @reviews = Review.all
  end

  def destroy
    @review = Review.find_by(id: params[:id])
    @review.comment = ""
    @review.save
    redirect_to [:admin, :reviews]
  end
end
