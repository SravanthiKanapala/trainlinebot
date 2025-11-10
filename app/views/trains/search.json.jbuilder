# app/views/trains/search.json.jbuilder

json.trips @trips do |trip|
  json.departure_station trip[:departure_station]
  json.departure_at trip[:departure_at]
  json.arrival_station trip[:arrival_station]
  json.arrival_at trip[:arrival_at]
  json.service_agencies trip[:service_agencies]
  json.duration_in_minutes trip[:duration_in_minutes]
  json.changeovers trip[:changeovers]
  json.products trip[:products]

  json.fares trip[:fares] do |fare|
    json.name fare[:name]
    json.price_in_cents fare[:price_in_cents]
    json.currency fare[:currency]
     json.comfort_class fare[:comfort_class]
  end
end


