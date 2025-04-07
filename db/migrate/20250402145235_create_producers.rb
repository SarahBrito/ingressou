class CreateProducers < ActiveRecord::Migration[8.0]
  def change
    create_table :producers do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.string :website
      t.string :social_media
      t.timestamps
    end
  end
end
