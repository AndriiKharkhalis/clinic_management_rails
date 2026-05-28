# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Appointments::CancelService, type: :service do
  let(:category) { Category.create!(name: "Therapy") }
  let(:doctor)   { Doctor.create!(phone: "+48111222333", password: "password", category: category) }
  let(:user1)    { User.create!(phone: "+48999888777", password: "password") }
  let(:user2)    { User.create!(phone: "+48555444333", password: "password") }

  describe "#call" do
    context "when cancellation is valid" do
      it "successfully cancels a future appointment" do
        appointment = Appointment.create!(user: user1, doctor: doctor, status: :open, start_time: Time.zone.now + 1.day)
        
        result = described_class.new(appointment, user1).call
        
        expect(result[:success]).to eq(true)
        expect(appointment.reload.status).to eq("cancelled")
      end
    end

    context "when cancellation is invalid" do
      it "fails if a user tries to cancel someone else's appointment" do
        appointment = Appointment.create!(user: user1, doctor: doctor, status: :open, start_time: Time.zone.now + 1.day)
        
        result = described_class.new(appointment, user2).call
        
        expect(result[:success]).to eq(false)
        expect(result[:message]).to eq("Unauthorized")
        expect(appointment.reload.status).to eq("open")
      end

      it "fails if the appointment is in the past" do
        appointment = Appointment.create!(user: user1, doctor: doctor, status: :open, start_time: Time.zone.now - 2.hours)
        
        result = described_class.new(appointment, user1).call
        
        expect(result[:success]).to eq(false)
        expect(result[:message]).to eq("Cannot cancel a past appointment")
      end
    end
  end
end
