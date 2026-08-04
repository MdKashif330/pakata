class Reserve < ApplicationRecord
  belongs_to :product, class_name: "Admin::Product"
  belongs_to :line_item
  belongs_to :customer
  belongs_to :user
  belongs_to :order

  scope :active, -> { where(active: true) }
end
