class Registration < ApplicationRecord
  belongs_to :attendee, class_name: "User"
  belongs_to :attended_event, class_name: "Event"

  enum :invitation_accepted, { no_invite: 0, accepted: 1, no_accept: 2 }

  scope :find_registration, ->(userid, eventid) { where(attendee_id: userid).where(attended_event_id: eventid) }

  def self.registration_exists?(userid, eventid)
    where(attendee_id: userid).where(attended_event_id: eventid).exists?
  end
end
