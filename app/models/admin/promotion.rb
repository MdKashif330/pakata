module Admin
  class Promotion < ApplicationRecord
    self.table_name = "admin_promotions"
    belongs_to :order, optional: true
  end
end
