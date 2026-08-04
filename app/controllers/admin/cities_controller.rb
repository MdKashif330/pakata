class Admin::CitiesController < AdminController
  def index
    #   if current_user.superadmin?
    #   else
    #   end
    #   if request.xhr?

    #   end

    #   respond_to do |format|
    #     format.js {}
    #     format.html
    #   end
  end

  def new
    @city = City.new
  end

  def create
    @city = City.new(city_params)
    respond_to do |format|
      if @city.save

        format.html { redirect_to admin_cities_url, notice: "City was successfully created." }
        format.json { render :show, status: :created, location: @admin_city }
      else
        format.html { render :new }
        format.json { render json: @admin_city.errors, status: :unprocessable_entity }
      end
    end
  end

  def show
    # @order_detail = Order.find(params[:id])
    # @line_items = if current_user.superadmin?
    #   @order_detail.line_items
    # else
    #   @order_detail.line_items.where(user_id: current_user.id)
    # end
  end

  def destroy
    #     @order = Order.find(params[:id])
    #     @order.update(state: "cancelled")
    #     @order.reserves.update_all(active: false)
    #     if current_user.superadmin?
    #     else
    #     redirect_to "/orders"
    #     end
    # end
  end

  def city_params
    # if current_user.has_role? :vendor
    # params[:admin_category][:user_id] = current_user.id
    # end
    # if params[:admin_category][:user_id]== nil
    # params[:admin_category][:user_id]
    # end
    params.require(:city).permit(:name, :country)
  end
end
