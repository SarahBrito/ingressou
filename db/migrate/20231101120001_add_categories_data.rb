class AddCategoriesData < ActiveRecord::Migration[7.0]
  def up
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

    category_model = Class.new(ActiveRecord::Base) do
      self.table_name = "categories"
    end

    categories.each do |category|
      category_model.create!(name: category)
    end
  end

  def down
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

    category_model = Class.new(ActiveRecord::Base) do
      self.table_name = "categories"
    end

    categories.each do |category|
      category_model.find_by(name: category)&.destroy
    end
  end
end
