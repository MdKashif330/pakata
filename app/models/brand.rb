class Brand < ApplicationRecord
  has_many :products, class_name: "Admin::Product"
end
