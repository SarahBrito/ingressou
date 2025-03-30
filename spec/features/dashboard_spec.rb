require 'rails_helper'

RSpec.feature "Dashboard Access", type: :feature do
  let(:user) { create(:user) }

  scenario "redirects to login page if user is not logged in", js: true do
    visit dashboard_index_path
    expect(page).to have_current_path(new_user_session_path)
    expect(page).to have_content("Log in")
  end

  scenario "allows access to the dashboard if user is logged in", js: true do
    sign_in(user)
    visit dashboard_index_path
    expect(page).to have_current_path(dashboard_index_path)
    expect(page).to have_content("Dashboard")
  end
end
