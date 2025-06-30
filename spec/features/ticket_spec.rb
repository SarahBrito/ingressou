require 'rails_helper'

RSpec.feature "Checkout" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }

  before do
    login_as(user, scope: :user)
  end

  scenario "User creates a ticket", js: true do
    events = create_list(:event, 3, status: "published", producer:)
    create(:lot, event: events[0])

    visit root_path

    expect(page).to have_content("Eventos")

    find("a[href='/shop/checkout/#{events[0].id}']").click

    expect(page).to have_content(events[0].title)

    expect { click_button "Comprar" }.to change { Order.count }.by(1)
                                      .and change { Ticket.count }.by(1)
  end

  scenario "Checkout should show next active batch when current batch is expired" do
    events = create_list(:event, 3, status: "published", producer:)
    first_lot = create(:lot, event: events[0], starts_on: 1.day.ago, ends_on: 3.day.from_now)
    second_lot = create(:lot, event: events[0], parent: first_lot, starts_on: first_lot.ends_on + 1.day, ends_on: 5.day.from_now)

    visit root_path

    find("a[href='/shop/checkout/#{events[0].id}']").click

    expect(page).to have_content(first_lot.price)

    first_lot.update!(ends_on: 1.day.ago)

    visit current_path

    expect(page).to have_content(second_lot.price)
  end

  scenario "User can only select a quantity less than or equal to available quantity", js: true do
    event = create(:event, status: "published", tickets_quantity: 5, producer:)
    create(:lot, event:)
    create(:order, status: "paid", event:)

    tickets_available = event.tickets_available

    visit root_path

    find("a[href='/shop/checkout/#{event.id}']").click

    expect(page).to have_content("Quantidade disponível: #{tickets_available}")

    tickets_available.times { find("button[data-quantity-target='increment']").click }

    expect(find("button[data-quantity-target='increment']")[:disabled]).to be true

    expect(find("input[data-quantity-target='quantity']").value).to eq(tickets_available.to_s)
  end
end
