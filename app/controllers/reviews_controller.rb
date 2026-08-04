class ReviewsController < ApplicationController
  def new
    @review = Review.new
  end

  def create
    @review = Review.new(rate: params[:rating], comment: params[:comment], product_id: params[:product_id])
    @review.save
  end

  private

  # def review_params

  #     params.require(:review).permit(:rate, :comment).merge(:customer_id , :product_id)
  # end
end
