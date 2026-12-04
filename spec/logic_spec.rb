# frozen_string_literal: true

require_relative '../lib/logic'

RSpec.describe 'RideTogether Core Logic' do
  describe 'next_id' do
    it 'returns 1 when records array is empty' do
      expect(next_id([])).to eq(1)
    end

    it 'returns max id + 1 when records exist' do
      records = [{ id: 1 }, { id: 4 }, { id: 2 }]
      expect(next_id(records)).to eq(5)
    end
  end

  describe 'can_book_trip?' do
    let(:active_trip) { { status: 'active', free_seats: 2 } }

    it 'returns true when seats are equal to free_seats (boundary case)' do
      expect(can_book_trip?(active_trip, 2)).to eq(true)
    end

    it 'returns false when requested seats exceed free_seats' do
      expect(can_book_trip?(active_trip, 3)).to eq(false)
    end

    it 'returns false when trip is completed' do
      completed_trip = { status: 'completed', free_seats: 3 }
      expect(can_book_trip?(completed_trip, 1)).to eq(false)
    end
  end

  describe 'filter_trips' do
    let(:trips) do
      [
        { to_city: 'Київ', free_seats: 2, status: 'active' },
        { to_city: 'Київ', free_seats: 0, status: 'active' },
        { to_city: 'Львів', free_seats: 3, status: 'active' }
      ]
    end

    it 'finds active trips with free seats matching destination' do
      result = filter_trips(trips, 'київ')
      expect(result.size).to eq(1)
      expect(result.first[:free_seats]).to eq(2)
    end

    it 'returns empty array when no trips match' do
      expect(filter_trips(trips, 'Одеса')).to eq([])
    end
  end
end
