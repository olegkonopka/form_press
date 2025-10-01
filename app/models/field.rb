class Field < ApplicationRecord
  enum :kind, { text: 0, number: 1, date: 2 } 

  has_many :form_components
  has_many :forms, through: :form_components

  has_many :entries

  validates :name, presence: true
  validates :kind, inclusion: { in: Field.kinds.keys }
end
