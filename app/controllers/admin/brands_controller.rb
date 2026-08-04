class Admin::BrandsController < AdminController
  before_action :set_brand, only: [:destroy]
  def index
    @brands = Brand.all
  end

  def create
    @brand = Brand.new(brand_params)
    respond_to do |format|
      if @brand.save

        format.html { redirect_to admin_brands_url, notice: "Brand was successfully created." }
        format.json { render :show, status: :created, location: @admin_brand }
      else
        format.html { render :new }
        format.json { render json: @admin_brand.errors, status: :unprocessable_entity }
      end
    end
  end

  def new
    @brand = Brand.new
  end

  def destroy
    @brand.destroy
    respond_to do |format|
      format.html { redirect_to admin_brands_url, notice: "Brand was successfully deleted." }
      format.json { head :no_content }
    end
  end

  def set_brand
    @brand = Brand.find_by_id(params[:id])
  end

  def brand_params
    params.require(:brand).permit(:name)
  end
end
