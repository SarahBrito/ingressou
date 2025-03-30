require 'rails_helper'

RSpec.feature "User Registration", type: :feature do
  scenario "registers a new user and redirects to the Dashboard", js: true do
    visit new_user_registration_path

    fill_in "Email", with: "user@example.com"
    fill_in "Password", with: "password"
    fill_in "Password confirmation", with: "password"
    click_button "Sign up"

    expect(page).to have_current_path(dashboard_index_path)
    expect(page).to have_content("Dashboard")
  end
end
