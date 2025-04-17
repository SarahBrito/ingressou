require 'rails_helper'

RSpec.feature "Event" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }
  let(:event_attributes) { attributes_for(:event) }

  before do
    login_as(user, scope: :user)
  end

  scenario "Create Event" do
    category = create(:category)

    visit producer_path(producer)

    find('a.Button--iconOnly').click

    expect(page).to have_content("Criar Evento")

    fill_in "Titulo", with: event_attributes[:title]
    fill_in "Descrição", with: event_attributes[:description]
    fill_in "Data de Início", with: event_attributes[:starts_at].strftime("%d/%m/%Y %H:%M")
    fill_in "Data de Término", with: event_attributes[:ends_at].strftime("%d/%m/%Y %H:%M")

    select category.name, from: "Categoria"

    click_button "Salvar"

    expect(page).to have_current_path(producer_path(producer))
  end

  scenario "List Events on Producer Show Page" do
    events = create_list(:event, 3, producer: producer)

    visit producer_path(producer)

    events.each do |event|
      expect(page).to have_content(event.title)
    end
  end

  scenario "Navigate to Event Show Page from Event Card" do
    event = create(:event, producer: producer)

    visit producer_path(producer)

    find("a[href='#{event_path(event)}']").click

    expect(page).to have_current_path(event_path(event))
    expect(page).to have_content(event.title)
  end

  scenario "Edit Event" do
    event = create(:event, producer: producer)

    visit event_path(event)

    click_link "Editar"

    expect(page).to have_content("Editar Evento")

    fill_in "Titulo", with: "Updated Event Title"
    select event.category.name, from: "Categoria"

    click_button "Salvar"

    expect(page).to have_content("Updated Event Title")
    expect(page).to have_current_path(event_path(event))
  end
end
