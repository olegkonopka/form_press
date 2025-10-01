class CreateFields < ActiveRecord::Migration[8.0]
  def change
    create_table :fields do |t|
      t.string :name, null: false
      t.integer :kind, null: false
      t.timestamps
    end
  end
end
