class CreateLots < ActiveRecord::Migration[8.0]
  def change
    create_table :lots do |t|
      t.references :event, null: false, foreign_key: true
      t.integer :price_cents, null: false
      t.datetime :starts_on, null: false
      t.datetime :ends_on, null: false
      t.string :status, default: "inactive"
      t.string :ancestry, collation: 'C'
      t.index :ancestry

      t.timestamps
    end
  end
end
