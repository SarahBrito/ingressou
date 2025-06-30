require 'rails_helper'

RSpec.feature "Event" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }

  before do
    login_as(user, scope: :user)
  end

  scenario "Create Event" do
    category = create(:category)

    visit producer_path(producer)

    find('a.Button--iconOnly').click

    expect(page).to have_content("Criar Evento")

    fill_in "Titulo", with: "Event Title"
    fill_in "Descrição", with: "Event Description"
    fill_in "Data de Início", with: (Date.tomorrow.to_time.change(hour: 10, min: 0)).strftime("%d/%m/%Y %H:%M")
    fill_in "Data de Término", with: (Date.tomorrow.to_time.change(hour: 12, min: 0)).strftime("%d/%m/%Y %H:%M")
    fill_in "Quantidade de Ingressos", with: 20

    select category.name, from: "Categoria"

    expect { click_button "Salvar" }.to change { Event.count }.by(1)

    expect(page).to have_current_path(producer_path(producer))
    expect(page).to have_content("Event Title")
    expect(page).to have_content("Event Description")
  end

  scenario "Create Event with New Address" do
    category = create(:category)

    visit producer_path(producer)

    find('a.Button--iconOnly').click

    expect(page).to have_content("Criar Evento")

    fill_in "Titulo", with: "Event Title"
    fill_in "Descrição", with: "Event Description"
    fill_in "Data de Início", with: (Date.tomorrow.to_time.change(hour: 10, min: 0)).strftime("%d/%m/%Y %H:%M")
    fill_in "Data de Término", with: (Date.tomorrow.to_time.change(hour: 12, min: 0)).strftime("%d/%m/%Y %H:%M")
    fill_in "Quantidade de Ingressos", with: 20

    select category.name, from: "Categoria"

    fill_in "Rua", with: "New Street"
    fill_in "Cidade", with: "New City"
    fill_in "Estado", with: "New State"

    expect { click_button "Salvar" }.to change { Event.count }.by(1)

    event = Event.last
    expect(event.address.street).to eq("New Street")
    expect(event.address.city).to eq("New City")
    expect(event.address.state).to eq("New State")

    expect(page).to have_current_path(producer_path(producer))
    expect(page).to have_content("Event Title")
  end

  scenario "List with Events on Producer Show Page" do
    events = create_list(:event, 3, producer:)

    visit producer_path(producer)

    events.each do |event|
      expect(page).to have_content(event.title)
    end
  end

  scenario "Does not list events on  producer page" do
    visit producer_path(producer)

    expect(page).to have_selector('a.Button--iconOnly')
    expect(page).not_to have_content("Event Title")
  end

  scenario "Navigate to Event Show Page from Event Card" do
    event = create(:event, producer:)

    visit producer_path(producer)

    find("a[href='#{event_path(event)}']").click

    expect(page).to have_current_path(event_path(event))
    expect(page).to have_content(event.title)
  end

  scenario "Edit Event" do
    event = create(:event, title: "Event title", producer:)

    visit event_path(event)

    click_link "Editar"

    expect(page).to have_content("Editar Evento")

    fill_in "Titulo", with: "Updated Event Title"

    select event.category.name, from: "Categoria"

    expect { click_button "Salvar" }.to change { event.reload.title }.from("Event title").to("Updated Event Title")

    expect(page).to have_content("Updated Event Title")
    expect(page).to have_current_path(event_path(event))
  end

  scenario "Edit Event Address" do
    address = create(:address, street: "Old Street", city: "Old City", state: "Old State")
    event = create(:event, title: "Event title", producer:, address: address)

    visit event_path(event)

    click_link "Editar"

    expect(page).to have_content("Editar Evento")

    fill_in "Rua", with: "Updated Street"
    fill_in "Cidade", with: "Updated City"
    fill_in "Estado", with: "Updated State"

    select event.category.name, from: "Categoria"

    expect { click_button "Salvar" }.to change { event.reload.address.street }.from("Old Street").to("Updated Street")

    expect(page).to have_content("Updated Street")
    expect(page).to have_content("Updated City")
    expect(page).to have_content("Updated State")
    expect(page).to have_current_path(event_path(event))
  end
end
