require 'rails_helper'

RSpec.feature "Order" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }

  before do
    login_as(user, scope: :user)
  end

  scenario "User creates a ticket", js: true do
    events = create_list(:event, 3, status: "published", producer: producer)
    create(:lot, event: events[0])

    visit root_path

    expect(page).to have_content("Eventos")

    find("a[href='/shop/checkout/#{events[0].id}']").click

    expect(page).to have_content(events[0].title)

    expect { click_button "Comprar" }.to change { Order.count }.by(1)
                                      .and change { Ticket.count }.by(1)
  end

  scenario "Checkout should show next active batch when current batch is expired" do
    events = create_list(:event, 3, status: "published", producer: producer)
    first_lot = create(:lot, event: events[0], starts_on: 1.day.ago, ends_on: 3.day.from_now)
    second_lot = create(:lot, event: events[0], parent: first_lot, starts_on: first_lot.ends_on + 1.day, ends_on: 5.day.from_now)

    visit root_path

    find("a[href='/shop/checkout/#{events[0].id}']").click

    expect(page).to have_content(first_lot.price)

    first_lot.update!(ends_on: 1.day.ago)

    visit current_path

    expect(page).to have_content(second_lot.price)
  end
end
