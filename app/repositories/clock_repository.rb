require 'date'

class ClockRepository < BaseRepository
  self.table_name = :clock

  def current_date
    row = dataset.first
    row.nil? ? Date.today : row[:current_date]
  end

  def set(date)
    if dataset.empty?
      dataset.insert(current_date: date)
    else
      dataset.update(current_date: date)
    end
  end
end
