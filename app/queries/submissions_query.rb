class SubmissionsQuery
  class << self
    def call(form_id:, field_id:, position:)
      new(form_id:, field_id:, position:).call
    end
  end

  def initialize(form_id:, field_id:, position:)
    @form_id = form_id
    @field_id = field_id
    @position = position
  end

  def call
    Entry.joins(:submission, :form_component)
         .where(submission_form)
         .where(component_position)
         .where(submission_field)
         .order(created_at: :desc)
         .pluck(:value)
  end

  private

  def submission_form
    {
      submissions: { form_id: @form_id }
    }
  end

  def submission_field
    {
      field_id: @field_id
    }
  end

  def component_position
    {
      form_components: { component_position: @position }
    }
  end
end
