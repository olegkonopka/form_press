class AddComponentNameToFormComponents < ActiveRecord::Migration[8.0]
  def change
    add_column :form_components, :component_name, :string, null: false, default: ""
  end
end
