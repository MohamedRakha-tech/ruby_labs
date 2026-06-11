class Event
  attr_reader :type, :description, :duration_minutes, :timestamp

  def initialize(type:, description:, duration_minutes:)
    @type = type
    @description = description
    @duration_minutes = duration_minutes
    @timestamp = Time.now
  end

  def to_s
    "[#{@timestamp.strftime('%Y-%m-%d %H:%M')}] #{@type.to_s.upcase} — #{@description} (#{@duration_minutes} min)"
  end
end
