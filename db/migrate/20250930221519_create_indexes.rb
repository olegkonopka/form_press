class CreateIndexes < ActiveRecord::Migration[8.0]
  def change
    add_index :fields, :name
    add_index :form_components, [:form_id, :component_position], name: "index_form_components_on_form_id_and_position"
    add_index :entries, [:field_id, :form_component_id, :submission_id, :created_at, :value], name: "index_entries_covering_value"
  end
end
