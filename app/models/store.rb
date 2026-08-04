class Store < ApplicationRecord
  enum :delivery_application, { cummulative: 0, max_delivery_only: 1, calculated: 2 }
  has_many :users, dependent: :nullify
  has_many :products, class_name: "Admin::Product", through: :users
end
