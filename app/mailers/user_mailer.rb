class UserMailer < ActionMailer::Base
  helper ApplicationHelper
  default from: "shoaib@gems.techverx"

  def order_confirmation(order, email)
    @order = order

    @url = "http://localhost:3000"
    @logo_url = "https://placeholdit.imgix.net/~text?txtsize=33&txt=350%C3%97150&w=150&h=150"
    mail(to: email, subject: "Order Detail")
  end

  def order_confirmation_vendor(order, email)
    @order = order
    total = 0
    order.each do |item|
      total += if item.product && item.product.discounted_price.present?
        begin
           item.quantity * item.product.discounted_price
        rescue
          "0"
         end
      else
        begin
           item.quantity * item.product.price
        rescue
          0
         end
      end
    end

    @total = total
    @url = "https://demoecommerce.herokuapp.com/"
    @logo_url = "https://placeholdit.imgix.net/~text?txtsize=33&txt=350%C3%97150&w=150&h=150"
    mail(to: email, subject: "New Order Placed, Order Detail")
  end
end
