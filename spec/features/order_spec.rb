require 'rails_helper'

RSpec.feature "Order" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }
  let(:event) { create(:event, producer: producer) }

  before do
    login_as(user, scope: :user)
  end

  scenario "list existing orders" do
    create(:lot, event: event)
    orders = create_list(:order, 2, event: event)

    visit event_orders_path(event)

    expect(page).to have_content("Pedidos - #{event.title}")

    orders.each do |order|
      expect(page).to have_content(Order.human_attribute_name(:status))
      expect(page).to have_content(order.amount)
      expect(page).to have_content(order.quantity)
    end
  end

  scenario "display message when there are no orders" do
    visit event_orders_path(event)

    expect(page).to have_content("Pedidos - #{event.title}")
    expect(page).to have_content("Nenhum pedido encontrado")
  end
end
