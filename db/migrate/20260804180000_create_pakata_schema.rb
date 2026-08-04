class CreatePakataSchema < ActiveRecord::Migration[8.1]
  def change
    enable_extension "plpgsql"
    enable_extension "pg_trgm"
    enable_extension "unaccent"

    create_table :addresses do |t|
      t.string :address_type
      t.timestamps null: false
      t.integer :order_id
      t.integer :customer_id
      t.string :country
      t.string :country_state
      t.string :city
      t.string :address
      t.string :phone_number
      t.string :mobile_number
    end

    create_table :admin_categories do |t|
      t.string :name
      t.integer :user_id
      t.timestamps null: false
      t.string :slug
      t.string :ancestry
    end
    add_index :admin_categories, :ancestry

    create_table :admin_categories_products, id: false do |t|
      t.integer :category_id
      t.integer :product_id
    end

    create_table :admin_category_translations do |t|
      t.integer :admin_category_id, null: false
      t.string :locale, null: false
      t.timestamps null: false
      t.string :name
    end
    add_index :admin_category_translations, :admin_category_id
    add_index :admin_category_translations, :locale

    create_table :admin_color_translations do |t|
      t.integer :admin_color_id, null: false
      t.string :locale, null: false
      t.timestamps null: false
      t.string :name
      t.string :value
    end
    add_index :admin_color_translations, :admin_color_id
    add_index :admin_color_translations, :locale

    create_table :admin_colors do |t|
      t.string :name
      t.string :value
      t.timestamps null: false
      t.integer :user_id
    end

    create_table :admin_colors_products do |t|
      t.integer :product_id
      t.integer :color_id
      t.timestamps null: false
    end

    create_table :admin_deal_of_days do |t|
      t.integer :product_id
      t.datetime :expiry_time
      t.timestamps null: false
    end

    create_table :admin_images do |t|
      t.string :avatar_file_name
      t.string :avatar_content_type
      t.integer :avatar_file_size
      t.datetime :avatar_updated_at
      t.integer :product_id
      t.timestamps null: false
      t.integer :imageable_id
      t.string :imageable_type
      t.integer :avatar_width
      t.integer :avatar_height
    end

    create_table :admin_product_translations do |t|
      t.integer :admin_product_id, null: false
      t.string :locale, null: false
      t.timestamps null: false
      t.string :name
      t.string :description
    end
    add_index :admin_product_translations, :admin_product_id
    add_index :admin_product_translations, :locale

    create_table :admin_products do |t|
      t.string :name
      t.integer :price
      t.integer :discounted_price
      t.string :description
      t.timestamps null: false
      t.string :avatar_file_name
      t.string :avatar_content_type
      t.integer :avatar_file_size
      t.datetime :avatar_updated_at
      t.string :user_id
      t.boolean :featured, default: false
      t.string :slug
      t.boolean :homepage, default: false
      t.integer :quantity, default: 0
      t.string :condition, default: "New"
      t.string :video_url
      t.string :pdf_url
    end

    create_table :admin_products_sizes do |t|
      t.integer :product_id
      t.integer :size_id
      t.timestamps null: false
    end

    create_table :admin_promotions do |t|
      t.string :code
      t.timestamps null: false
    end

    create_table :admin_size_translations do |t|
      t.integer :admin_size_id, null: false
      t.string :locale, null: false
      t.timestamps null: false
      t.string :name
      t.string :value
    end
    add_index :admin_size_translations, :admin_size_id
    add_index :admin_size_translations, :locale

    create_table :admin_sizes do |t|
      t.string :name
      t.string :value
      t.timestamps null: false
      t.integer :user_id
    end

    create_table :admin_testimonial_translations do |t|
      t.integer :admin_testimonial_id
      t.string :locale
      t.string :name
      t.string :description
      t.string :value
    end

    create_table :admin_testimonials do |t|
      t.string :name
      t.text :description
      t.timestamps null: false
    end

    create_table :customers do |t|
      t.integer :user_id
      t.timestamps null: false
      t.string :email, default: "", null: false
      t.string :encrypted_password, default: "", null: false
      t.string :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at
      t.integer :sign_in_count, default: 0, null: false
      t.datetime :current_sign_in_at
      t.datetime :last_sign_in_at
      t.inet :current_sign_in_ip
      t.inet :last_sign_in_ip
      t.string :first_name
      t.string :last_name
      t.string :phone_number
      t.string :mobile_number
    end
    add_index :customers, :email, unique: true
    add_index :customers, :reset_password_token, unique: true

    create_table :friendly_id_slugs do |t|
      t.string :slug, null: false
      t.integer :sluggable_id, null: false
      t.string :sluggable_type, limit: 50
      t.string :scope
      t.datetime :created_at
    end
    add_index :friendly_id_slugs, [ :slug, :sluggable_type, :scope ], unique: true, name: "index_friendly_id_slugs_uniqueness"
    add_index :friendly_id_slugs, [ :slug, :sluggable_type ]
    add_index :friendly_id_slugs, :sluggable_id
    add_index :friendly_id_slugs, :sluggable_type

    create_table :line_items do |t|
      t.integer :quantity
      t.integer :product_id
      t.integer :order_id
      t.timestamps null: false
      t.integer :size_id
      t.integer :color_id
      t.integer :user_id
    end

    create_table :newsletter_subscribers do |t|
      t.string :email
      t.timestamps null: false
    end

    create_table :orders do |t|
      t.decimal :total, precision: 10, scale: 2, default: 0.0, null: false
      t.string :state
      t.integer :user_id
      t.datetime :completed_at
      t.decimal :payment_total, precision: 10, scale: 2, default: 0.0
      t.string :shipment_state
      t.string :payment_state
      t.string :email
      t.text :special_instructions
      t.timestamps null: false
      t.string :number
      t.string :phone
      t.string :first_name
      t.string :last_name
      t.string :delivery_name
      t.string :order_notes
      t.string :country
      t.string :country_state
      t.string :city
      t.string :payment_type
      t.integer :customer_id
      t.string :guest_token
    end

    create_table :payment_methods do |t|
      t.string :name
      t.timestamps null: false
    end

    create_table :pg_search_documents do |t|
      t.text :content
      t.integer :searchable_id
      t.string :searchable_type
      t.timestamps null: false
    end
    add_index :pg_search_documents, [ :searchable_type, :searchable_id ]

    create_table :reserves do |t|
      t.integer :quantity, default: 0
      t.boolean :active, default: true
      t.integer :product_id
      t.integer :line_item_id
      t.integer :order_id
      t.integer :user_id
      t.integer :customer_id
      t.timestamps null: false
    end

    create_table :reviews do |t|
      t.string :comment
      t.integer :rate
      t.integer :product_id
      t.integer :customer_id
    end

    create_table :roles do |t|
      t.string :name
      t.integer :resource_id
      t.string :resource_type
      t.timestamps
    end
    add_index :roles, [ :name, :resource_type, :resource_id ]
    add_index :roles, :name

    create_table :stores do |t|
      t.string :currency, default: "USD", null: false
      t.timestamps null: false
      t.string :facebook_link
      t.string :twitter_link
      t.string :pintrest_link
      t.string :google_link
      t.string :youtube_link
      t.string :contact_email
      t.string :contact_address
    end

    create_table :user_translations do |t|
      t.integer :user_id, null: false
      t.string :locale, null: false
      t.timestamps null: false
      t.string :name
      t.string :location
    end
    add_index :user_translations, :locale
    add_index :user_translations, :user_id

    create_table :users do |t|
      t.string :name
      t.string :location
      t.timestamps null: false
      t.string :email, default: "", null: false
      t.string :encrypted_password, default: "", null: false
      t.string :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at
      t.integer :sign_in_count, default: 0, null: false
      t.datetime :current_sign_in_at
      t.datetime :last_sign_in_at
      t.string :current_sign_in_ip
      t.string :last_sign_in_ip
      t.float :lat
      t.float :lng
      t.string :avatar_file_name
      t.string :avatar_content_type
      t.integer :avatar_file_size
      t.datetime :avatar_updated_at
      t.boolean :verified, default: false
    end
    add_index :users, :email, unique: true
    add_index :users, :reset_password_token, unique: true

    create_table :users_roles, id: false do |t|
      t.integer :user_id
      t.integer :role_id
    end
    add_index :users_roles, [ :user_id, :role_id ]
  end
end
