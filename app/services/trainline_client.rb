# frozen_string_literal: true

require "json"
require "net/http"
require "uri"

class TrainlineClient
  class UnauthorizedError < StandardError; end

  TRAINLINE_API_URL = "https://api.thetrainline.com/v1/search"
  CACHE_PATH = Rails.root.join("tmp", "trainline_data.json")

  def initialize
    @use_mock = ENV["TRAINLINE_API_KEY"].nil?
  end

  def search(from:, to:, date:)
    puts "DEBUG: TrainlineClient.search called with from='#{from}', to='#{to}', date='#{date}'"

    unless File.exist?(CACHE_PATH)
      puts "⚠️ No cache file found at #{CACHE_PATH}, returning empty list"
      return []
    end

    data = JSON.parse(File.read(CACHE_PATH), symbolize_names: true)
    from = from.to_s.strip.downcase
    to   = to.to_s.strip.downcase
    requested_date = Date.parse(date) rescue nil

    filtered = data.select do |trip|
      trip_from = "#{trip[:from]} #{trip[:departure_station]}".to_s.downcase
      trip_to   = "#{trip[:to]} #{trip[:arrival_station]}".to_s.downcase
      route_match = trip_from.include?(from) && trip_to.include?(to)

      trip_date = Date.parse(trip[:departure_at]) rescue nil
      date_match = requested_date.nil? || trip_date == requested_date

      route_match && date_match
    end

    puts "DEBUG: Found #{filtered.size} trips for '#{from}' → '#{to}' on #{requested_date}"
    filtered
  end
end
