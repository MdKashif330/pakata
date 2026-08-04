class User < ApplicationRecord
  rolify
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :omniauthable
  has_many :products, class_name: "Admin::Product"
  has_many :sizes, class_name: "Admin::Size"
  has_many :colors, class_name: "Admin::Color"
  # has_many :categories, class_name: "Admin::Category"
  has_many :line_items
  belongs_to :store, optional: true
  has_many :reserves, class_name: "Reserve"

  has_attached_file :avatar, styles: { thumbnail: "170x88" }
  do_not_validate_attachment_file_type :avatar
  validates_attachment_content_type :avatar, content_type: /\Aimage\/.*\Z/
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :trackable, :validatable
  translates :name, :location

  geocoded_by :full_street_address, latitude: :lat, longitude: :lng
  after_validation :geocode, if: ->(obj) { obj.location.present? && obj.location_changed? }

  after_save :validate_or_create_store

  def validate_or_create_store
    if store.blank?
      build_store(name: self.name).save!
      save!
    end
  end

  def full_street_address
    # convert address to geocoded values
    location.to_s
  end

  def clearance_levels
    # Array of role names
    roles.pluck(:name)
  end

  def superadmin?
    self && has_role?(:superadmin)
  end
end
