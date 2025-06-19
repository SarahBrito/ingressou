require 'rails_helper'

RSpec.feature "Home Page" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }

  scenario "displays only published events" do
    published_event = create(:event, status: "published", producer: producer)
    create(:lot, event: published_event)
    draft_event = create(:event, producer: producer)
    create(:lot, event: draft_event)

    visit root_path

    expect(page).to have_content("Eventos")
    save_and_open_page
    expect(page).to have_content(published_event.title[0..7])
    expect(page).not_to have_content(draft_event.title)
  end

  scenario "navigate to login page" do
    visit root_path
    click_link "Entrar"
    expect(page).to have_current_path(new_user_session_path)
    expect(page).to have_content("Log in")
  end
end
