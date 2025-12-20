class EventsController < ApplicationController
  before_action :require_login, except: [:index, :show]
  before_action :set_event, only: [:show, :edit, :update, :destroy]

  def index
    @events = Event.all
  end

  def show
    @registration = Registration.new # For the form on the show page
  end

  def new
    @event = current_user.events.build
  end

  def create
    @event = current_user.events.build(event_params)
    if @event.save
      redirect_to @event, notice: 'Event created!'
    else
      render :new
    end
  end

  def edit
    # Add authorization check here if needed (only owner can edit)
  end

  def update
    if @event.update(event_params)
      redirect_to @event, notice: 'Event updated.'
    else
      render :edit
    end
  end

  def destroy
    @event.destroy
    redirect_to events_path, notice: 'Event deleted.'
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def event_params
    params.require(:event).permit(:name, :date, :location, :description)
  end
end