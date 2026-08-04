class AddMartfuryFeatures < ActiveRecord::Migration[8.1]
  def change
    create_table :brands, if_not_exists: true do |t|
      t.string :name
      t.timestamps null: false
    end

    create_table :cities, if_not_exists: true do |t|
      t.string :name
      t.string :country
      t.timestamps null: false
    end

    create_table :searchkeywords, if_not_exists: true do |t|
      t.string :content
      t.integer :count
      t.integer :customer_id
      t.string :IPaddress
      t.timestamps null: false
    end

    create_table :pro_points, if_not_exists: true do |t|
      t.string :title
      t.string :description
      t.string :icon_class
      t.timestamps null: false
    end

    change_table :admin_products, bulk: true do |t|
      t.string :brand_id unless column_exists?(:admin_products, :brand_id)
      t.boolean :approved, default: false unless column_exists?(:admin_products, :approved)
      t.text :key_points unless column_exists?(:admin_products, :key_points)
      t.string :identifier unless column_exists?(:admin_products, :identifier)
      t.integer :delivery unless column_exists?(:admin_products, :delivery)
      t.string :pdf_file_name unless column_exists?(:admin_products, :pdf_file_name)
      t.string :pdf_content_type unless column_exists?(:admin_products, :pdf_content_type)
      t.integer :pdf_file_size unless column_exists?(:admin_products, :pdf_file_size)
      t.datetime :pdf_updated_at unless column_exists?(:admin_products, :pdf_updated_at)
    end

    change_table :stores, bulk: true do |t|
      t.string :name unless column_exists?(:stores, :name)
      t.integer :delivery_application unless column_exists?(:stores, :delivery_application)
    end
  end
end
