class UsersController < ApplicationController
  before_action :authenticate_user!
  def show
    @events = User.find(params[:id]).events
    @attended_events = User.find(params[:id]).attended_events
  end
end
