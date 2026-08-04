module Admin
  class Testimonial < ApplicationRecord
    self.table_name = "admin_testimonials"
    has_one :image, as: :imageable, dependent: :destroy
    accepts_nested_attributes_for :image, reject_if: proc { |attributes| attributes["avatar"].blank? }
    translates :name, :description
  end
end
