class Admin::OrdersController < AdminController
  def index
    if current_user.superadmin?
      @orders = Order.acccountable.order(created_at: :desc)
    else
      line_items_ids = LineItem.where(user_id: current_user.id).collect(&:id)
      @orders = Order.acccountable.joins(:line_items).where("line_items.id IN (?)", line_items_ids).order(created_at: :desc)
      # @orders = Order.where(state: 'complete').order(created_at: :desc)

    end
    if request.xhr?
      if params[:user_id].present?
        line_items_ids = LineItem.where(user_id: params[:user_id]).collect(&:id)
        @orders = Order.acccountable.joins(:line_items).where("line_items.id IN (?)", line_items_ids).order(created_at: :desc)

      else
        @orders = Order.acccountable.order(created_at: :desc)
      end
    end

    respond_to do |format|
      format.js {}
      format.html
    end
  end

  def show
    @order_detail = Order.find(params[:id])
    @line_items = if current_user.superadmin?
      @order_detail.line_items
    else
      @order_detail.line_items.where(user_id: current_user.id)
    end
  end

  def destroy
    @order = Order.find(params[:id])
    @order.update(state: "cancelled")
    @order.reserves.update_all(active: false)
    if current_user.superadmin?
    else
      redirect_to "/orders"
    end
  end
end
