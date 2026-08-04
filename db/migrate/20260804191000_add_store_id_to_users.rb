class AddStoreIdToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :store_id, :integer unless column_exists?(:users, :store_id)
  end
end
