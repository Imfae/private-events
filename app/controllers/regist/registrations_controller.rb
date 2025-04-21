class Regist::RegistrationsController < ApplicationController
  before_action :authenticate_user!

  def create
    if Registration.registration_exists?(params[:attendee_id], params[:event_id])
      flash[:error] = "Error: User already in record!"
    else
      Event.find(params[:event_id]).registrations.create(attendee_id: params[:attendee_id]) do |r|
        r.invitation_accepted = params[:invitation] if params[:invitation]
      end
      params[:invitation] ? flash[:success] = "User invited!" : flash[:success] = "User registered!"
    end
    redirect_to event_path(params[:event_id])
  end

  def destroy
    @registration = Registration.find_registration(current_user.id, params[:event_id]).first.destroy
    redirect_to event_path(params[:id])
  end

  def update
    @registration = Registration.find_registration(current_user.id, params[:event_id]).first
    @registration.update(invitation_accepted: params[:invitation_accepted])
    redirect_to user_path(current_user)
  end
end
