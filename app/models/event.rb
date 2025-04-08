class Event < ApplicationRecord
  has_many :registrations, foreign_key: :attended_event_id, dependent: :destroy
  has_many :attendees, through: :registrations
  belongs_to :creator, class_name: "User"

  validates :title, :description, :venue, :date, presence: true

  scope :past, -> { where("date < ?", DateTime.now) }
  scope :upcoming, -> { where("date >= ?", DateTime.now) }
end
