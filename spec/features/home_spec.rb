require 'rails_helper'

RSpec.feature "Home Page", type: :feature do
  scenario "displays the correct title", js: true do
    visit root_path
    expect(page).to have_content("Home")
  end
end
