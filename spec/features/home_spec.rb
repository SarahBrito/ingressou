require 'rails_helper'

RSpec.feature "Home Page" do
  scenario "displays the correct title" do
    visit root_path
    expect(page).to have_content("Eventos")
  end

  scenario "navigate to login page" do
    visit root_path
    click_link "Entrar"
    expect(page).to have_current_path(new_user_session_path)
    expect(page).to have_content("Log in")
  end
end
