require 'rails_helper'

RSpec.feature "User Login", type: :feature do
  let(:user) { User.create(email: "test@example.com", password: "password") }

  scenario "logs in and redirects to the Dashboard", js: true do
    visit new_user_session_path

    fill_in "Email", with: user.email
    fill_in "Password", with: user.password
    click_button "Log in"

    expect(page).to have_current_path(dashboard_path)
    expect(page).to have_content("Dashboard")
  end
end
