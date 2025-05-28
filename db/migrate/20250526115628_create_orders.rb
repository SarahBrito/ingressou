class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.references :event, null: false, foreign_key: true
      t.string :status, default: "pending"
      t.integer :amount_cents, null: false
      t.integer :quantity, null: false

      t.timestamps
    end
  end
end
