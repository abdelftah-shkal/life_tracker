require_relative 'handler'

class FileHandler < Handler
  def initialize(log_file = 'lifetrack.log')
    @log_file = log_file
  end

  def handle(event)
    File.open(@log_file, 'a') do |f|
      f.puts "[#{event.timestamp.strftime('%Y-%m-%d %H:%M')}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
    end
  end
end
