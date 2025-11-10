class TrainsController < ApplicationController
  def index
    if params[:from].present? && params[:to].present?
      perform_search
    end
  rescue => e
    flash.now[:alert] = "An error occurred while loading: #{e.message}"
  end

  def search
    if params[:from].blank? || params[:to].blank?
      respond_to do |format|
        format.html { redirect_to root_path, alert: "Please enter both departure and arrival stations." }
        format.json { render json: { error: "Missing parameters 'from' or 'to'" }, status: :bad_request }
        
      end
      return
    end

    begin
      perform_search

      respond_to do |format|
        format.html { render :index }
        format.json { render :search }
      end
    rescue TrainlineClient::UnauthorizedError
      respond_to do |format|
        format.html { redirect_to root_path, alert: "Trainline API unauthorized. Please check your credentials." }
        format.json { render json: { error: "Unauthorized: invalid or missing API key." }, status: :unauthorized }
      end
    rescue => e
      logger.error "Train search failed: #{e.message}"
      respond_to do |format|
        format.html { redirect_to root_path, alert: "Error during search: #{e.message}" }
        format.json { render json: { error: e.message }, status: :internal_server_error }
      end
    end
  end

  private

def perform_search
  from = params[:from].to_s.strip.downcase
  to   = params[:to].to_s.strip.downcase
  date = params[:date]


  client = TrainlineClient.new
  all_trips = client.search(from: from, to: to, date: date)
  @trips = all_trips.select do |trip|
  trip_from = "#{trip[:from]} #{trip[:departure_station]}".downcase
  trip_to   = "#{trip[:to]} #{trip[:arrival_station]}".downcase
  trip_from.include?(from) && trip_to.include?(to)
end


puts "DEBUG: Found #{@trips.size} matching trips"
end


end