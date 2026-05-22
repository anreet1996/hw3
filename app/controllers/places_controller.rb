class PlacesController < ApplicationController

  def index
    @places = Place.all
  end

  def show
    @place = Place.find(params[:id])
  end

  def new
    @place = Place.new
  end

  def create
    place = Place.new(params.require(:place).permit(:name))
    place.save
    redirect_to("/places/#{place.id}")
  end

end