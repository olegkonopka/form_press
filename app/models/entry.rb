class Entry < ApplicationRecord
  belongs_to :submission
  belongs_to :form_component
  belongs_to :field

  validates :value, presence: true
  validates :submission, :form_component, :field, presence: true
end
