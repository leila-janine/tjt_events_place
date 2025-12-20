class Admin::DashboardController < ApplicationController
  before_action :require_admin # Implement this private method to check current_user.admin?

  def index
    @total_events = Event.count
    @total_attendees = Registration.count
  end
end