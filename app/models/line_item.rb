class LineItem < ApplicationRecord
  belongs_to :order
  belongs_to :user
  has_one :reserve, class_name: "Reserve"

  belongs_to :product, class_name: "Admin::Product"
  delegate :store, to: :product, allow_nil: true

  def get_name
    product.name
  rescue
    ""
  end

  def get_image
    product.images.first.avatar.url(:thumbnail)
  rescue
    "http://s3.amazonaws.com/commerceassets/admin/images/avatars/000/000/089/large/data?1473265319"
  end

  def get_size
    product.images.first.avatar.url
  rescue
    ""
  end

  def size_name
    Admin::Size.find(size_id).name
  rescue
    ""
  end

  def color_name
    Admin::Color.find(color_id).name
  rescue
    ""
  end

  def total
    if product.discounted_price.present?
      quantity * product.discounted_price
    else
      begin
         quantity * product.price
      rescue
        "0"
       end
    end
  end

  def price
    if product.discounted_price.present?
      product.discounted_price
    else
      begin
         product.price
      rescue
        "0"
       end
    end
  end

  def self.store_ids
    includes(product: [user: :store]).map{|line| line.store.id}.uniq
  end

  def self.stores
    Store.where(id: self.store_ids)
  end
end
