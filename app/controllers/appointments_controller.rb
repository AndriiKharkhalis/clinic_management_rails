# frozen_string_literal: true

class AppointmentsController < ApplicationController
  before_action :authenticate_user!

  def create
    @doctor = Doctor.find(params[:doctor_id])
  
    start_time = params[:start_time]

    result = Appointments::CreateService.new(current_user, @doctor, start_time).call

    if result[:success]
      formatted_time = Time.zone.parse(start_time).strftime('%H:%M')
      redirect_to profile_path, notice: "Successfully booked for #{formatted_time}!"
    else
      redirect_back fallback_location: root_path, alert: result[:message]
    end
  end

  def cancel
    @appointment = Appointment.find(params[:id])
    
    result = Appointments::CancelService.new(@appointment, current_user).call

    if result[:success]
      redirect_to profile_path, notice: "Your appointment has been successfully cancelled."
    else
      redirect_to profile_path, alert: result[:message]
    end
  end
end
