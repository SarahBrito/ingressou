class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :title
      t.text :description
      t.datetime :starts_at
      t.datetime :ends_at
      t.references :address, foreign_key: true
      t.references :producer, foreign_key: true
      t.references :category, foreing_key: true
      t.string :status
      t.timestamps
    end
  end
end
