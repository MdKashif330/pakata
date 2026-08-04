class CategoriesController < ApplicationController
  def index
    @products = Admin::Product.approved
  end

  def show
    @category = Admin::Category.friendly.find(params[:id])

    respond_to do |format|
      format.js {}
      format.html
    end
  end
end
