# frozen_string_literal: true

def next_id(records)
  return 1 if records.empty?

  records.map { |r| r[:id].to_i }.max + 1
end

def can_book_trip?(trip, seats_requested)
  return false if trip.nil? || seats_requested <= 0

  trip[:status] == 'active' && trip[:free_seats] >= seats_requested
end

def filter_trips(trips, destination)
  trips.select do |trip|
    trip[:status] == 'active' && trip[:free_seats].to_i.positive? && trip[:to_city].downcase.include?(destination.downcase.strip)
  end
end
