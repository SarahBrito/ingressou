class AddTicketsQuantityToEvents < ActiveRecord::Migration[8.0]
  def change
    add_column :events, :tickets_quantity, :integer, null: false
  end
end
