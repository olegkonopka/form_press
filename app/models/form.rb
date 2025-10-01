class Form < ApplicationRecord
  has_many :submissions
  has_many :form_components, dependent: :destroy
  has_many :fields, through: :form_components

  validates :title, presence: true
  validates :form_components, presence: true
end
