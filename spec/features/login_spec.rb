require 'rails_helper'

RSpec.feature "User Login" do
  let(:user) { create(:user) }
  let(:user_with_producer) { create(:user, :with_producer) }

  xit scenario "logs in and redirects to the Dashboard" do
    visit new_user_session_path

    fill_in "Email", with: user.email
    fill_in "Password", with: user.password
    click_button "Log in"

    expect(page).to have_current_path(dashboard_index_path)
    expect(page).to have_content("Dashboard")
  end

  scenario "redirects to new producer page if user has no producer" do
    visit new_user_session_path

    fill_in "Email", with: user.email
    fill_in "Password", with: user.password
    click_button "Log in"

    expect(page).to have_current_path(new_producer_path)
    expect(page).to have_content("Novo Produtor")
  end

  scenario "redirects to producer show page if user has a producer" do
    visit new_user_session_path

    fill_in "Email", with: user_with_producer.email
    fill_in "Password", with: user_with_producer.password
    click_button "Log in"

    expect(page).to have_current_path(producer_path(user_with_producer.producers.first))
    expect(page).to have_content(user_with_producer.producers.first.name)
  end
end
