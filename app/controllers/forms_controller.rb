class FormsController < ApplicationController
  def new
    @form_object = FormBuilderForm.new
    @fields = Field.all
  end

  def index
    @forms = Form.all.order(created_at: :desc)
  end

  def create
    @form_object = FormBuilderForm.new(form_object_params)

    if @form_object.save
      notice = 'Form created successfully'
      respond_to do |format|
        format.turbo_stream { redirect_to forms_path, notice: notice }
      end
    else
      alert = "Could not save: #{@form_object.errors.full_messages.join(', ')}"
      respond_to do |format|
        format.turbo_stream { redirect_to new_form_path, alert: alert }
      end
    end
  end

  private

  def form_object_params
    params.require(:form).permit(
      :title,
      fields: [:field_id, :name]
    )
  end
end
