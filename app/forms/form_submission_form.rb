class FormSubmissionForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attr_reader :form, :submission
  attr_accessor :values

  validates :form, presence: true

  def initialize(form:, values: {})
    @form = form
    @values = values
    @submission = form.submissions.build
  end

  def save
    ActiveRecord::Base.transaction do
      values.each do |form_component_id, raw_value|
        form_component = form.form_components.find(form_component_id)
        next unless form_component

        submission.entries.build(
          form_component: form_component,
          field: form_component.field,
          value: raw_value
        )
      end

      submission.save!
    end

    true
  rescue StandardError => e
    errors.add(:base, e.message)
    false
  end
end
