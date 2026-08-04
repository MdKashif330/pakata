class ProductsController < ApplicationController
  def polulate_breadcrums
    if @product.present?
      if @product.category_ids.present?
        root_chain = Admin::Category.ancestors_of(@product.category_ids.last)
        root_chain.each do |category|
          @breadcrums.push({ url: "", text: category.name })
        end
      end
    end
  end

  def show
    @brand_products = []
    @product = Admin::Product.approved.friendly.find(params[:id])
    # @avg_rating = @product.get_avg_rating if @product.present?

    @category_product = Admin::Product.where(id: @product.categories.map(&:products).flatten.map(&:id))

    @vendor_product = Admin::Product.where(user_id: @product.user_id)
    if @product.brand.present?
      @brand_products = @product.brand.products
    end
    @top_sellers = Admin::Product.order(created_at: :desc)
    @featured_products = Admin::Product.where(featured: "true")

    @category_products = @category_product.where.not(id: @product.id)
    @vendor_products = @vendor_product.where.not(id: @product.id)
    @top_sellers = @top_sellers.where.not(id: @product.id)
    @featured_products = @featured_products.where.not(id: @product.id)

    if request.xhr?
      if params[:id].present?
        @product = Admin::Product.friendly.find(params[:id])
        # render partial: "details_popup"
        # render partial: "shared/modals/product_quickview"
      end
    end
    @min_price = Admin::Product.minimum("price")
    @max_price = Admin::Product.maximum("price")
    # for brands
    user_ids = Admin::Product.where.not(user_id: nil).collect(&:user_id).uniq
    @brands = User.where(id: user_ids)
    # brands end

    polulate_breadcrums
    set_header_configurations

    respond_to do |format|
      format.js {}
      format.html
      format.json {}
    end
  end

  def index
    @selected_sizes = Admin::Size.where(id: params[:sizes_ids]) if params[:sizes_ids].present?
    @selected_colors = Admin::Color.where(id: params[:colors_ids]) if params[:colors_ids].present?
    @category = Admin::Category.friendly.find(params[:category_id]) if params[:category_id].present?
    @sizes = Admin::Size.all
    @colors = Admin::Color.all

    @products = if @category.present?
      @category.all_products.approved.joins(:translations).with_translations(I18n.locale)
    else
      Admin::Product.approved.joins(:translations).with_translations(I18n.locale)
    end
    if params[:search].present?
      @products = @products
        .where("
               LOWER(admin_product_translations.name) LIKE ? or
               LOWER(admin_product_translations.description) LIKE ?",
               "%#{params[:search]}%".downcase, "%#{params[:search]}%".downcase)

      search_keyword = Searchkeyword.find_or_create_by(content: params[:search])
      search_keyword.update!(count: search_keyword.count + 1)
    end

    if params[:vendor].present?
      @products = products.where(user_id: params[:vendor])
      @sizes = @sizes.where(user_id: params[:vendor])
      @colors = @colors.where(user_id: params[:vendor])
    end

    if params[:category].present?
      # category = Admin::Category.find(params[:category])
      # @products = category.products.includes(:sizes)
      # ids = @products.collect(&:user_id).uniq

      # @sizes = Admin::Size.all.where(user_id: ids)
      # @colors = Admin::Color.all.where(user_id: ids)
    end

    if params[:sorting_order].present?
      @products = Admin::Product.other_filter_sort(@products, params[:sorting_order])

    end
    if params[:search_param] && params[:sorting_order].present?
      @products = Admin::Product.joins(:translations).with_translations(I18n.locale).where("LOWER(admin_product_translations.name) LIKE ?", "%#{params[:search_param]}%".downcase).where(user_id: params[:vendor])
      @products = Admin::Product.other_filter_sort(@products, params[:sorting_order])

    end
    @total_products = @products.count
    @min_price = begin
      @products.min_by(&:price).price
                 rescue
                   "0"
    end
    @max_price = begin
      @products.sort_by(&:price).reverse.first.price
                 rescue
                   "0"
    end
    if params[:mobile].present?
    else
      @products = Kaminari.paginate_array(@products, total_count: @products.count).page(params[:page]).per(12)
    end

    polulate_breadcrums
    set_header_configurations

    respond_to do |format|
      format.js {}
      format.html
      format.json {}
    end
  end
end
