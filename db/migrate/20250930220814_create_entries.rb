class CreateEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :entries do |t|
      t.references :submission, null: false, foreign_key: true
      t.references :form_component, null: false, foreign_key: true
      t.references :field, null: false, foreign_key: true
      t.text :value
      t.timestamps
    end
  end
end
