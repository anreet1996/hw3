class EntriesController < ApplicationController

  def new
    @entry = Entry.new
    @place = Place.find(params[:place_id])
  end

  def create
    entry = Entry.new(params.require(:entry).permit(:title, :description, :occurred_on, :place_id))
    entry.save
    redirect_to("/places/#{entry.place_id}")
  end

end