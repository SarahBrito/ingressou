class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :title, null: false
      t.text :description
      t.datetime :starts_at, null: false
      t.datetime :ends_at, null: false
      t.references :address, foreign_key: true
      t.references :producer, foreign_key: true
      t.references :category, foreign_key: true
      t.string :status
      t.timestamps
    end
  end
end
