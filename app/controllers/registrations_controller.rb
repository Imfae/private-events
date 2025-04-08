class RegistrationsController < ApplicationController
  before_action :authenticate_user!

  def create
    user_id = params[:registration] ? params[:registration][:attendee_id] : current_user.id
    if Registration.registration_exists?(user_id, params[:event_id])
      flash[:error] = "Error: User already registered!"
      redirect_to event_path(params[:event_id])
    else
      @registration = Registration.create(attendee_id: user_id, attended_event_id: params[:event_id])
      redirect_to user_path(current_user.id)
    end
  end

  def destroy
    @registration = Registration.find_registration(current_user.id, params[:id]).first.destroy
    redirect_to event_path(params[:id])
  end
end
