require 'rails_helper'

RSpec.feature "Home Page" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }

  scenario "should only show published events with active lots" do
    published_event = create(:event, :with_lot, status: "published", producer:)
    published_event_with_inactive_lot = create(:event, :with_lot, status: "published", producer:)
    published_event_with_inactive_lot.lots.first.update!(status: "inactive")
    draft_event = create(:event, :with_lot, producer:)
    sold_out_event = create(:event, :with_lot, status: "sold_out", producer:)

    visit root_path

    expect(page).to have_content("Eventos")
    expect(page).to have_content(published_event.title[0..7])
    expect(page).not_to have_content(published_event_with_inactive_lot.title[0..7])
    expect(page).not_to have_content(draft_event.title)
    expect(page).not_to have_content(sold_out_event.title)
  end

  scenario "navigate to login page" do
    visit root_path
    click_link "Entrar"
    expect(page).to have_current_path(new_user_session_path)
    expect(page).to have_content("Log in")
  end
end
