class Customer < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :omniauthable

  has_many :addresses
  has_many :orders
  belongs_to :user, optional: true
  has_many :reviews
  has_many :reserves, class_name: "Reserve"

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :trackable, :validatable
  accepts_nested_attributes_for :addresses

  def name
    "#{first_name} #{last_name}"
  end
end
