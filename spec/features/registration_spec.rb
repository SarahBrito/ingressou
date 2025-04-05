require 'rails_helper'

RSpec.feature "User Registration" do
  xit scenario "registers a new user and redirects to the Dashboard" do
    visit new_user_registration_path

    fill_in "Email", with: "user@example.com"
    fill_in "Password", with: "password"
    fill_in "Password confirmation", with: "password"
    click_button "Sign up"

    expect(page).to have_current_path(dashboard_index_path)
    expect(page).to have_content("Dashboard")
  end

  scenario "registers a new user and redirects to new producer page" do
    visit new_user_registration_path

    fill_in "Email", with: "user@example.com"
    fill_in "Password", with: "password"
    fill_in "Password confirmation", with: "password"
    click_button "Sign up"

    expect(page).to have_current_path(new_producer_path)
    expect(page).to have_content("Novo Produtor")
  end
end
