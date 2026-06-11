require_relative 'event'
require_relative 'handler'
require_relative 'console_handler'
require_relative 'file_handler'
require_relative 'html_dashboard'
require_relative 'event_router'

class LifeTrack
  EVENT_TYPES = {
    '1' => 'Work',
    '2' => 'Study',
    '3' => 'Exercise',
    '4' => 'Meal'
  }

  def initialize
    @router = EventRouter.new
    @router.register(ConsoleHandler.new)
    @router.register(FileHandler.new)
    @router.register(HtmlDashboard.new)
  end

  def run
    puts "\n=== LifeTrack ==="
    loop do
      show_menu
      choice = gets.chomp.strip
      break if choice == '5'

      type = EVENT_TYPES[choice]
      unless type
        puts "Invalid option."
        next
      end

      print "Description: "
      desc = gets.chomp.strip
      print "Duration (minutes): "
      dur = gets.chomp.strip.to_i

      event = Event.new(type: type, description: desc, duration: dur)
      @router.dispatch(event)
      puts "✓ Event logged."
    end
    puts "Goodbye!"
  end

  private

  def show_menu
    puts "1. Log a work session"
    puts "2. Log a study session"
    puts "3. Log an exercise session"
    puts "4. Log a meal"
    puts "5. Exit"
    print "\nChoose an option: "
  end
end

LifeTrack.new.run if __FILE__ == $0
