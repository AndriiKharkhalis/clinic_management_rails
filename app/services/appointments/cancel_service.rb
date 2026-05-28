# frozen_string_literal: true
module Appointments
  class CancelService
    def initialize(appointment, user)
      @appointment = appointment
      @user = user
    end

    def call
      return { success: false, message: "Unauthorized" } if @appointment.user_id != @user.id
      
      return { success: false, message: "Cannot cancel a completed or already cancelled appointment" } unless @appointment.open?
      return { success: false, message: "Cannot cancel a past appointment" } if @appointment.start_time < Time.zone.now

      if @appointment.update(status: :cancelled)
        { success: true }
      else
        { success: false, message: @appointment.errors.full_messages.to_sentence }
      end
    end
  end
end
