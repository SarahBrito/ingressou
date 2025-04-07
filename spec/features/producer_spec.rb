require 'rails_helper'

RSpec.feature "Producer Access" do
  let(:user) { create(:user, :with_producer) }
  let(:producer) { user.producers.first }

  scenario "redirects to login page if user is not logged in" do
    visit producer_path(producer)
    expect(page).to have_current_path(new_user_session_path)
    expect(page).to have_content("Log in")
  end

  scenario "allows access to the producer page if user is logged in" do
    sign_in(user)
    visit producer_path(producer)
    expect(page).to have_current_path(producer_path(producer))
    expect(page).to have_content(producer.name)
  end
end
