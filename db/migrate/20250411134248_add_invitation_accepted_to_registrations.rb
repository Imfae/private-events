class AddInvitationAcceptedToRegistrations < ActiveRecord::Migration[7.2]
  def change
    add_column :registrations, :invitation_accepted, :integer, default: 0
  end
end
