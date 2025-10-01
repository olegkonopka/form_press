module FormsHelper

  def new_form_select_options
    [["-- field type --", ""]] + Field.all.map { |field| [field.name, field.id] }
  end
end
