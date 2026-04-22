class CreateWords < ActiveRecord::Migration[8.1]
  def change
    create_table :words do |t|
      t.string :text, null: false
      t.text :definition
      t.text :example
      t.timestamps
    end
    add_index :words, :text, unique: true
  end
end
