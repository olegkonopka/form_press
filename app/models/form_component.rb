class FormComponent < ApplicationRecord
  belongs_to :form
  belongs_to :field

  has_many :entries, dependent: :destroy

  validates :component_position, numericality: { only_integer: true }, allow_nil: true
  validates :component_name, presence: true

  delegate :kind, to: :field
  alias_attribute :name, :component_name
  alias_attribute :position, :component_position
end
