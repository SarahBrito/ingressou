class CreateCategory < ActiveRecord::Migration[8.0]
  def up
    create_table :categories do |t|
      t.string :name, null: false
      t.timestamps
    end

    categories = [
      "Competição ou torneio",
      "Corrida",
      "Curso, aula, treinamento ou workshop",
      "Drive-in",
      "Espetáculos",
      "Feira, festival ou exposição",
      "Festa, festival ou show",
      "Meetup ou evento de networking",
      "Missa ou culto",
      "Outro",
      "Palestra, congresso ou seminário",
      "Passeios, excursões ou tour",
      "Retiro ou acampamento"
    ]

    categories.each do |category_name|
      execute <<-SQL
        INSERT INTO categories (name, created_at, updated_at)
        VALUES ('#{category_name}', NOW(), NOW());
      SQL
    end
  end

  def down
    drop_table :categories
  end
end
