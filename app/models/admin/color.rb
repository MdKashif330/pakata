module Admin
  class Color < ApplicationRecord
    self.table_name = "admin_colors"

    has_and_belongs_to_many :products,
                            class_name: "Admin::Product",
                            join_table: "admin_colors_products",
                            foreign_key: "color_id",
                            association_foreign_key: "product_id"

    belongs_to :user, optional: true
    translates :name, :value
  end
end
