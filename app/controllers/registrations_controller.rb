class RegistrationsController < ApplicationController
  def create
    @event = Event.find(params[:event_id])
    @registration = @event.registrations.build(registration_params)
    
    if @registration.save
      redirect_to @event, notice: 'Registration successful!'
    else
      # If fails, re-render the event show page so errors display
      render 'events/show'
    end
  end

  def edit
    @event = Event.find(params[:event_id])
    @registration = @event.registrations.find(params[:id])
  end

  def update
    @event = Event.find(params[:event_id])
    @registration = @event.registrations.find(params[:id])
    if @registration.update(registration_params)
      redirect_to @event, notice: 'Registration updated.'
    else
      render :edit
    end
  end

  private
  def registration_params
    params.require(:registration).permit(:attendee_name, :attendee_email)
  end
end