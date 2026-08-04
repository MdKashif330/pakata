class HomeController < ApplicationController
  before_action :polulate_breadcrums

  def polulate_breadcrums
    @breadcrums = []
  end

  def index
    @test_products = Admin::Product.approved

    @sales_products = Admin::Product.where.not(discounted_price: nil).order(created_at: :desc)
    @featured_products = Admin::Product.where(featured: "true").order(created_at: :desc)
    @unfeatured_products = Admin::Product.where(homepage: "true").order(created_at: :desc)
    @admin_deal_of_days = Admin::DealOfDay.where("expiry_time >= ?", DateTime.now).order("expiry_time")

    @testimonials = Admin::Testimonial.all
    @categories_all = Admin::Category.all
    # for brands
    user_ids = Admin::Product.where.not(user_id: nil).collect(&:user_id).uniq
    @brands = User.where(id: user_ids)
    # brands end

    # if Admin::Category.second && Admin::Category.second.products.present?
    #   @category_two = Admin::Category.second.products.order("RANDOM()")
    #   @category_two_name = Admin::Category.second.name
    # else
    #   @category_two = begin
    #                Admin::Category.fourth.products.order("RANDOM()")
    #                   rescue
    #                     ""
    #              end
    #   @category_two_name = begin
    #                    Admin::Category.fourth.name
    #                        rescue
    #                          ""
    #                  end

    # end

    # if Admin::Category.third && Admin::Category.third.products.present?
    #   @category_three = Admin::Category.third.products.order("RANDOM()")
    #   @category_three_name = Admin::Category.third.name
    # else
    #   @category_three = begin
    #                  Admin::Category.fifth.products.order("RANDOM()")
    #                     rescue
    #                       ""
    #                end
    #   @category_three_name = begin
    #                      Admin::Category.fifth.name
    #                          rescue
    #                            ""
    #                    end

    # end

    # if Admin::Category.first && Admin::Category.first.products.present?
    #   @category_one = Admin::Category.first.products.order("RANDOM()")
    #   @category_one_name = Admin::Category.first.name
    # else
    #   @category_one = begin
    #                Admin::Category.sixth.products.order("RANDOM()")
    #                   rescue
    #                     ""
    #              end
    #   @category_one_name = begin
    #                    Admin::Category.sixth.name
    #                        rescue
    #                          ""
    #                  end

    # end
  end

  def change_languages
    session["language"] = params[:lang]
    render nothing: true
  end
end
