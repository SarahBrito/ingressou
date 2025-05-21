require 'rails_helper'

RSpec.feature "Lot" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }
  let(:event) { create(:event, producer: producer) }

  before do
    login_as(user, scope: :user)
  end

  scenario "Create Lot" do
    event = create(:event, producer: producer)

    visit event_path(event)

    expect(page).to have_link("Adicionar Lote")
    click_link "Adicionar Lote"

    fill_in "Preço", with: "100.00"
    fill_in "Data de Início", with: Date.tomorrow.strftime("%d/%m/%Y")
    fill_in "Data de Término", with: (Date.tomorrow + 2).strftime("%d/%m/%Y")

    expect { find("##{find('tool-tip', text: 'Salvar lote')[:for]}").click }.to change { Lot.count }.by(1)
  end

  scenario "Edit Lot" do
    lot = create(:lot, price_cents: "1000", event: event)

    visit event_path(event)

    find("a[href='/events/#{event.id}/lots/#{lot.id}/edit']").click

    fill_in "Preço", with: "1500"

    expect { find("##{find('tool-tip', text: 'Salvar lote')[:for]}").click }.to change { lot.reload.price_cents }.from(1000).to(150000)

    expect(page).to have_content("R$1,500.00")
  end

  xit scenario "Delete Lot" do
    first_lot = create(:lot, event: event)
    event.reload
    second_lot = create(:lot, event: event)

    visit event_path(event)

    expect { find("a[href='/events/#{event.id}/lots/#{second_lot.id}'] button").click }.to change { Lot.count }.by(-1)
  end


  scenario "First lot of the event must be created with active status" do
    visit event_path(event)

    click_link "Adicionar Lote"

    fill_in "Preço", with: "1000"
    fill_in "Data de Início", with: Date.tomorrow.strftime("%d/%m/%Y")
    fill_in "Data de Término", with: (Date.tomorrow + 2).strftime("%d/%m/%Y")

    find('button.bg-green-500[type="submit"]').click

    lot = event.lots.order(:created_at).first
    expect(lot.status).to eq("active")
  end

  scenario "Start date of next lot must be end date of previous lot plus 1 day" do
    visit event_path(event)

    # Create first lot
    click_link "Adicionar Lote"

    fill_in "Preço", with: "1000"
    fill_in "Data de Início", with: Date.tomorrow.strftime("%d/%m/%Y")
    fill_in "Data de Término", with: (Date.tomorrow + 2).strftime("%d/%m/%Y")
    find('button.bg-green-500[type="submit"]').click

    first_lot = event.lots.order(:created_at).first
    start_date_for_next_lot = (first_lot.ends_on + 1.day).strftime("%d/%m/%Y")

    # Create second lot
    click_link "Adicionar Lote"

    fill_in "Preço", with: "1000"
    fill_in "Data de Início", with: start_date_for_next_lot
    fill_in "Data de Término", with: (first_lot.ends_on + 3.days).strftime("%d/%m/%Y")
    find('button.bg-green-500[type="submit"]').click

    second_lot = event.lots.order(:created_at).last
    expect(second_lot.starts_on.strftime("%d/%m/%Y")).to eq(start_date_for_next_lot)
  end
end
