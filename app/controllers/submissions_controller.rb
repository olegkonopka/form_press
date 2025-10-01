class SubmissionsController < ApplicationController
  before_action :set_form

  def new; end

  def index; end

  def query
    result = ::SubmissionsQuery.call(form_id: params[:form_id], field_id: params[:field_id], position: params[:position])

    render json: { values: result }
  end

  def create
    form_obj = FormSubmissionForm.new(form: @form, values: submission_params[:values])

    if form_obj.save
      notice = 'Submission saved successfully.'
      respond_to do |format|
        format.turbo_stream { redirect_to form_submissions_path(@form), notice: notice }
      end
    else
      alert = "Could not save: #{form_obj.errors.full_messages.join(', ')}"
      respond_to do |format|
        format.turbo_stream { redirect_to new_form_submission_path(@form), alert: alert }
      end
    end
  end

  private

  def set_form
    @form = Form.find(params[:form_id])
  end

  def submission_params
    params.permit(values: {})
  end
end
