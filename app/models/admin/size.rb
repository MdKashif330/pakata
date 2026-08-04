module Admin
  class Size < ApplicationRecord
    self.table_name = "admin_sizes"

    has_and_belongs_to_many :products,
                            class_name: "Admin::Product",
                            join_table: "admin_products_sizes",
                            foreign_key: "size_id",
                            association_foreign_key: "product_id"

    belongs_to :user, optional: true
    translates :name, :value
  end
end
