require 'rails_helper'

RSpec.feature "User Registration" do
  scenario "registers a new user and redirects to new producer page" do
    visit new_user_registration_path

    fill_in "E-mail", with: "user@example.com"
    fill_in "Senha", with: "password"
    fill_in "Confirmação de Senha", with: "password"
    click_button "Sign up"

    expect(page).to have_current_path(new_producer_path)
    expect(page).to have_content("Novo Produtor")
  end
end
