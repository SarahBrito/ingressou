require 'rails_helper'

RSpec.feature "Order" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }

  before do
    login_as(user, scope: :user)
  end

  scenario "User creates a ticket", js: true do
    events = create_list(:event, 3, producer: producer)
    create(:lot, event: events[0])

    visit root_path

    expect(page).to have_content("Eventos")

    find("a[href='/shop/checkout/#{events[0].id}']").click

    expect(page).to have_content(events[0].title)

    find("button[data-action*='increment']").click

    expect { click_button "Comprar" }.to change { Order.count }.by(1)
                                      .and change { Ticket.count }.by(1)
  end
end
