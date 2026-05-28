# frozen_string_literal: true

require 'rails_helper'

RSpec.feature "Patient appointment cancellation", type: :feature do
  let!(:category)    { Category.create!(name: "Cardiology") }
  let!(:doctor)      { Doctor.create!(phone: "+48111222333", password: "password", category: category) }
  let!(:user)        { User.create!(phone: "+48999888777", password: "password") }
  let!(:appointment) { Appointment.create!(user: user, doctor: doctor, status: :open, start_time: Time.zone.now + 1.day) }

  scenario "Patient logs in and successfully cancels a future appointment" do
    visit new_user_session_path
    fill_in "Phone", with: user.phone
    fill_in "Password", with: "password"
    click_button "Log in"

    expect(page).to have_current_path(profile_path)
    expect(page).to have_content("My Appointments")

    expect(page).to have_content("OPEN")

    click_button "Cancel Appointment"

    expect(page).to have_content("Your appointment has been successfully cancelled.")
    expect(page).to have_content("CANCELLED")
    expect(page).to have_content("This appointment was cancelled.")
    expect(page).not_to have_button("Cancel Appointment")

    appointment.reload
    expect(appointment.status).to eq("cancelled")
  end
end
