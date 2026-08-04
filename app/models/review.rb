class Review < ApplicationRecord
  belongs_to :product, class_name: "Admin::Product"
  belongs_to :customer
end
