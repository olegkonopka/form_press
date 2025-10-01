class Submission < ApplicationRecord
  belongs_to :form
  has_many :entries, dependent: :destroy

  validates :form, presence: true
end
