class FixProductUserIdType < ActiveRecord::Migration[8.1]
  def up
    # Convert string user_id/brand_id to integers where possible
    change_column :admin_products, :user_id, "bigint USING NULLIF(user_id, '')::bigint"
    change_column :admin_products, :brand_id, "bigint USING NULLIF(brand_id, '')::bigint" if column_exists?(:admin_products, :brand_id)
  end

  def down
    change_column :admin_products, :user_id, :string
    change_column :admin_products, :brand_id, :string if column_exists?(:admin_products, :brand_id)
  end
end
