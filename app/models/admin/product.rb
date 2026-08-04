module Admin
  class Product < ApplicationRecord
    include PgSearch::Model
    include ApplicationHelper

    self.table_name = "admin_products"

    multisearchable against: [:name, :user_id], using: {
      tsearch: { prefix: true },
      trigram: {}
    }
    pg_search_scope :size_search, associated_against: {
      sizes: [:name]
    }

    scope :from_verified_vendors, -> { joins(:user).where(users: { verified: true }) }
    # keep listing usable without verified vendors
    default_scope { order(updated_at: :desc) }

    scope :sort_by_update, -> { order(updated_at: :desc) }
    scope :approved, -> { where(approved: true) }

    validates_numericality_of :price, greater_than: 0, less_than: 2147483646
    validates_uniqueness_of :identifier, allow_blank: true
    validates_numericality_of :discounted_price, greater_than: 0, less_than: 2147483646, allow_blank: true

    has_and_belongs_to_many :categories,
                            class_name: "Admin::Category",
                            join_table: "admin_categories_products",
                            foreign_key: "product_id",
                            association_foreign_key: "category_id"
    has_many :images, as: :imageable, dependent: :destroy
    has_many :line_items, dependent: :delete_all
    has_many :deal_of_days, class_name: "Admin::DealOfDay", dependent: :destroy
    belongs_to :user, optional: true
    delegate :store, to: :user, allow_nil: true

    has_and_belongs_to_many :sizes,
                            class_name: "Admin::Size",
                            join_table: "admin_products_sizes",
                            foreign_key: "product_id",
                            association_foreign_key: "size_id"
    has_and_belongs_to_many :colors,
                            class_name: "Admin::Color",
                            join_table: "admin_colors_products",
                            foreign_key: "product_id",
                            association_foreign_key: "color_id"
    has_many :reviews
    has_many :reserves, class_name: "Reserve"
    belongs_to :brand, optional: true

    # has_attached_file :avatar, styles: {thumbnail: "60x60#"}
    # validates_attachment_content_type :avatar, :content_type => ["image/jpg", "image/jpeg", "image/png", "image/gif"]

    has_attached_file :pdf
    validates_attachment :pdf, content_type: {
      content_type: %w[application/pdf application/msword application/vnd.openxmlformats-officedocument.wordprocessingml.document]
    }

    accepts_nested_attributes_for :images
    accepts_nested_attributes_for :sizes
    accepts_nested_attributes_for :colors
    accepts_nested_attributes_for :categories
    extend FriendlyId
    friendly_id :name, use: :slugged
    translates :name, :description

    SORT_OPTIONS = [
      ["asc_price", "Price: Lowest first"],
      ["desc_price", "Price: Highest first"],
      ["asc_name", "Product Name: A to Z"],
      ["desc_name", "Product Name: Z to A"],
      ["in_stock", "In Stock"]
    ]

    def self.filter_search(params, products)
      products = products.find_by_colors(products, params[:colors_ids]) if params[:colors_ids].present?
      products = products.find_by_sizes(products, params[:sizes_ids]) if params[:sizes_ids].present?
      products = products.find_by_price(products, params[:min_price], params[:max_price]) if params[:min_price].present? && params[:max_price].present?
      products
    end

    def self.find_by_colors(products, colors_ids)
      products.joins(:colors).where("admin_colors_products.color_id IN (?)", colors_ids).try(:uniq)
    end

    def self.find_by_sizes(products, sizes_ids)
      products.joins(:sizes).where("admin_products_sizes.size_id IN (?)", sizes_ids).try(:uniq)
    end

    def self.find_by_price(products, min_price, max_price)
      products.where("price >= ? AND price <= ?", min_price, max_price)
    end

    def get_avg_rating
      reviews.map(&:rate).sum.to_i / reviews.count
    rescue
      0
    end

    def discount_percentage
      if discounted_price.present?
        ((1 - (discounted_price.to_f / price.to_f)) * 100).round
      else
        0
      end
    end

    def sell_quantity
      (quantity - reserves.active.map(&:quantity).sum)
    end

    def self.other_filter_sort(products, sort)
      puts products = case sort
      when "asc_name"
        products.sort_by(&:name)
      when "desc_name"
        products.sort_by(&:name).reverse
      when "desc_price"
        products.sort_by(&:price).reverse
      when "asc_price"
        products.sort_by(&:price)
      else
        products
           end
      products
    end

    def store_name
      store.name
    rescue
      business_name
    end

    def brand_name
      brand.name
    rescue
      business_name
    end

    def display_price
      discounted_price.present? ? discounted_price : price
    end

    def self.default_image
      "/assets/default/product_default.png"
    end

    def set_identifier
      unless identifier.present?
        self.identifier = make_identifier_for(self)
      end
    end

    def self.store_ids
      joins(user: :store).map { |product| product.store.id }.uniq
    end
  end
end
