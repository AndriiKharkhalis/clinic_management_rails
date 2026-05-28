# frozen_string_literal: true

class Doctor < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, authentication_keys: [:phone]
  belongs_to :category
  has_many :appointments
  has_many :users, through: :appointments

  validates :phone, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 6 }, if: -> { password.present? }
  validates :phone, format: { with: /\A\+48\d{9}\z/, message: "must be in format +48XXXXXXXXX" }

  def self.ransackable_associations(auth_object = nil)
  ["appointments", "category", "users"]
  end

  def self.ransackable_attributes(auth_object = nil)
  ["first_name", "last_name", "phone", "id", "category_id"]
  end

  def display_name
    "#{first_name} #{last_name}"
  end

  def available_slots(date)
    work_start_hour = 9
    work_end_hour = 17
    
    now = Time.zone.now
    target_date = date.to_date

    if target_date == now.to_date && now.hour >= work_end_hour
      target_date = target_date + 1.day
    end

    start_time = Time.zone.parse("#{target_date} #{format('%02d', work_start_hour)}:00:00")
    end_time = Time.zone.parse("#{target_date} #{format('%02d', work_end_hour)}:00:00")
    
    slots = []
    current_slot = start_time

    while current_slot < end_time
      is_in_past = current_slot < (now + 10.minutes)
      is_taken = appointments.where(status: :open)
                             .where(start_time: current_slot)
                             .exists?
      
      slots << current_slot unless is_in_past || is_taken
      current_slot += 30.minutes
    end
    slots
  end

end
