class Admin::ImagesController < AdminController
  before_action :set_admin_product, only: [:destroy]
  before_action :set_image, only: [:destroy]

  def destroy
    @image.destroy
    respond_to do |format|
      format.html { redirect_to edit_admin_product_url(@admin_product), notice: "Product was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_admin_product
    @admin_product = Admin::Product.friendly.find(params[:product_id])
  end

  def set_image
    @image = @admin_product.images.find_by_id params[:id]
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def images_params
    params.require(:admin_product).permit(
      :id, :homepage, :description, :brand_id, :name, :quantity, :video_url,
      :pdf_url, :approved, :condition, :featured, :price, :user_id, :discounted_price,
      images_attributes: [:name, avatar: []], category_ids: [], size_ids: [], color_ids: []
    )
  end
end
