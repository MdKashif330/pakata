class Admin::ProductsController < AdminController
  before_action :set_admin_product, only: [:show, :edit, :update, :destroy]

  # GET /admin/products
  # GET /admin/products.json
  def index
    # @admin_products = Admin::Product.all

    @admin_products = if current_user.has_role? :superadmin
      Admin::Product.unscoped.sort_by_update
    else
      Admin::Product.where(user_id: current_user.id)
    end

    if request.xhr?
      @admin_products = if params[:user_id].present?
        Admin::Product.where(user_id: params[:user_id])
      else
        Admin::Product.all
      end
    end

    respond_to do |format|
      format.js {}
      format.html
    end
  end

  # GET /admin/products/1
  # GET /admin/products/1.json
  def show
  end

  # def delimg
  # end
  # GET /admin/products/new
  def new
    @admin_product = @current_user.products.build
    # @admin_product.images.build
    @categories = Admin::Category.all
  end

  # GET /admin/products/1/edit
  def edit
    @categories = Admin::Category.all
    # unless @admin_product.images.present?
    # @admin_product.images.build
    # end
  end

  # POST /admin/products
  # POST /admin/products.json
  def create
    @admin_product = Admin::Product.new(admin_product_params)

    respond_to do |format|
      if @admin_product.save

        if params[:skip_crop].blank? && params[:image_data].present? && (params[:admin_product][:image].length == 1)
          image_st = params[:image_data].split(",")[1]
          decoded_data = Base64.decode64(image_st)
          data = StringIO.new(decoded_data)
          @admin_product.images.create(avatar: data)
        else

          if params[:admin_product][:image] && params[:admin_product][:image][:avatar]
            params[:admin_product][:image][:avatar].each { |image|
              @admin_product.images.create(avatar: image)
            }
          end
        end

        format.html { redirect_to admin_products_url, notice: "Product was successfully created." }
        format.json { render :show, status: :created, location: @admin_product }
      else
        format.html { redirect_to new_admin_product_url, notice: @admin_product.errors }
        format.json { render json: @admin_product.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /admin/products/1
  # PATCH/PUT /admin/products/1.json
  def update
    respond_to do |format|
      if @admin_product.update(admin_product_params)
        if params[:skip_crop].blank? && params[:image_data].present?
          image_st = params[:image_data].split(",")[1]
          decoded_data = Base64.decode64(image_st)
          data = StringIO.new(decoded_data)
          @admin_product.images.create(avatar: data)
        else

          if params[:admin_product][:image] && params[:admin_product][:image][:avatar]

            params[:admin_product][:image][:avatar].each { |image|
              @admin_product.images.create(avatar: image)
            }
          end
        end
        # @admin_product.update(admin_product_params)

        format.html { redirect_to admin_products_url, notice: "Product was successfully updated." }
        format.json { render :show, status: :ok, location: @admin_product }
      else
        format.html { redirect_to edit_admin_product_url, notice: @admin_product.errors }
        format.json { render json: @admin_product.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /admin/products/1
  # DELETE /admin/products/1.json
  def destroy
    @admin_product.destroy
    respond_to do |format|
      format.html { redirect_to admin_products_url, notice: "Product was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def get_size_and_color_of_product
    @current_user_colors = Admin::Color.where(user_id: params[:vendor])
    @current_user_Size = Admin::Size.where(user_id: params[:vendor])
    @current_user_categories = Admin::Category.where(user_id: params[:vendor])

    respond_to do |format|
      format.js {}
      format.html
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_admin_product
    @admin_product = Admin::Product.unscoped.friendly.find(params[:id])
  end

  # Never trust parameters from the scary internet, only allow the white list through.
  def admin_product_params
    if params[:admin_product][:name].present?
      string = params[:admin_product][:name]
      params[:admin_product][:name] = string.slice(0, 1).capitalize + string.slice(1..-1)
    end

    if current_user.has_role? :vendor
      params[:admin_product][:user_id] = current_user.id
    end

    params.require(:admin_product).permit(
      :id, :identifier, :homepage, :description, :brand_id, :name, :quantity, :video_url, :pdf, :key_points,
      :approved, :condition, :featured, :price, :user_id, :discounted_price, :delivery,
      images_attributes: [:name, avatar: []], category_ids: [], size_ids: [], color_ids: []
    )
  end
end
