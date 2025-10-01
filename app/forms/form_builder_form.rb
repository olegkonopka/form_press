class FormBuilderForm
  include ActiveModel::Model

  attr_accessor :title, :fields
  attr_reader :form

  validates :title, presence: true

  def initialize(attributes = {})
    @fields = attributes[:fields]
    @form = Form.new(title: attributes[:title])
  end

  def save
    ActiveRecord::Base.transaction do
      fields.to_a.each_with_index do |obj, index|
        form.form_components.build(
          field_id: obj[:field_id],
          component_name: obj[:name],
          component_position: index + 1
        )
      end
      form.save!
    end

    true
  rescue StandardError => e
    errors.add(:base, e.message)
    false
  end
end
