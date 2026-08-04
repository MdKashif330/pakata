module Admin
  class Category < ApplicationRecord
    self.table_name = "admin_categories"

    has_and_belongs_to_many :products,
                            class_name: "Admin::Product",
                            join_table: "admin_categories_products",
                            foreign_key: "category_id",
                            association_foreign_key: "product_id"

    has_one :image, as: :imageable, dependent: :destroy
    accepts_nested_attributes_for :image, reject_if: proc { |attributes| attributes["avatar"].blank? }
    translates :name
    extend FriendlyId
    friendly_id :name, use: [:slugged, :finders]
    has_ancestry

    def full_name
      cat = self
      result = name
      while cat.parent.present?
        result = "#{cat.parent.name} > #{result}"
        cat = cat.parent
      end
      result
    end

    def all_products
      Admin::Product.approved.includes(:categories).where(admin_categories: { id: (descendant_ids + [id]) })
    end
  end
end
