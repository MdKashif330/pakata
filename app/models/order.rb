class Order < ApplicationRecord
  has_many :line_items
  belongs_to :customer
  has_one :promotion, class_name: "Admin::Promotion"
  accepts_nested_attributes_for :customer, reject_if: :all_blank, allow_destroy: true
  # accepts_nested_attributes_for :customer
  has_one :address
  has_many :reserves, class_name: "Reserve"
  has_many :products, through: :line_items

  delegate :stores, to: :line_items, allow_nil: true

  accepts_nested_attributes_for :address
  ORDER_NUMBER_LENGTH = 9
  ORDER_NUMBER_LETTERS = false
  ORDER_NUMBER_PREFIX = "R"
  PAYMENT_TYPES = ["Cash On Delivery"]

  scope :not_cancelled, -> { where.not(state: "cancelled") }

  scope :acccountable, -> { where(state: ["complete", "cancelled"]) }

  before_validation :generate_order_number, on: :create

  def generate_order_number(options = {})
    options[:length] ||= ORDER_NUMBER_LENGTH
    options[:letters] ||= ORDER_NUMBER_LETTERS
    options[:prefix] ||= ORDER_NUMBER_PREFIX

    possible = (0..9).to_a
    possible += ("A".."Z").to_a if options[:letters]

    self.number ||= loop do
      # Make a random number.
      random = "#{options[:prefix]}#{(0...options[:length]).map { possible.sample }.join}"
      # Use the random  number if no other order exists with it.
      if self.class.exists?(number: random)
        # If over half of all possible options are taken add another digit.
        options[:length] += 1 if self.class.count > (10**options[:length] / 2)
      else
        break random
      end
    end
  end

  def vendor_based_sum(user_id)
    total = 0
    line_items = self.line_items.where(user_id: user_id)
    line_items.each do |item|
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
    total
  end

  def sub_total
    total = 0
    line_items.each do |item|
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
    total
  end

  def total_price
    total = sub_total
    total_delivery = 0
    stores.each do |store|
      total_delivery += get_delivery(store)
    end
    total + total_delivery
  end

  def full_address
    address = self.address
    if address.present?
      "#{address.address}, #{address.city}, #{address.country_state}, #{address.country}"
    else
      "No address found"
    end
  end

  def permanent_address
    address = customer.addresses.first

    if address.present?
      "#{address.address}, #{address.city}, #{address.country_state}, #{address.country}"
    else
      "No address found"
    end
  end

  def products_of(store)
    products.includes(user: :store).where(id: store.products.ids)
  end

  def get_delivery(store)
    filtered = products_of(store)
    delivery = if store.cummulative?
      filtered.sum(:delivery)
    elsif store.max_delivery_only?
      filtered.max(:delivery)
    elsif store.calculated?
      filtered.max(:delivery) + filtered.avg(:delivery)
    end
    delivery || 0
  end
end
