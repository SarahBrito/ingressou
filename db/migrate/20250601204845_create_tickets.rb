class CreateTickets < ActiveRecord::Migration[8.0]
  def change
    create_table :tickets do |t|
      t.references :lot, null: false, foreign_key: true
      t.references :order, null: false, foreign_key: true
      t.string :code, null: false

      t.timestamps
    end
  end
end
