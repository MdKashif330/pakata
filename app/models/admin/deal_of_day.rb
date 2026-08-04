module Admin
  class DealOfDay < ApplicationRecord
    self.table_name = "admin_deal_of_days"
    belongs_to :product, class_name: "Admin::Product", optional: true
  end
end
