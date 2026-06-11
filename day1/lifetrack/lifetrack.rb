require_relative 'event'
require_relative 'handler'
require_relative 'console_handler'
require_relative 'file_handler'
require_relative 'html_handler'
require_relative 'event_router'

router = EventRouter.new
router.register(ConsoleHandler.new)
router.register(FileHandler.new)
router.register(HtmlHandler.new)

require_relative 'slack_notifier'
router.register(SlackNotifier.new)

EVENT_TYPES = {
  '1' => { type: :work,    label: 'Log a work session' },
  '2' => { type: :study,   label: 'Log a study session' },
  '3' => { type: :exercise, label: 'Log an exercise session' },
  '4' => { type: :meal,    label: 'Log a meal' }
}

puts '=== LifeTrack ==='
loop do
  puts
  EVENT_TYPES.each { |key, val| puts "#{key}. #{val[:label]}" }
  puts '5. Exit'
  puts
  print 'Choose an option: '
  choice = gets&.chomp&.strip

  break if choice == '5'

  unless EVENT_TYPES[choice]
    puts 'Invalid option.'
    next
  end

  print 'Description: '
  description = gets&.chomp&.strip
  print 'Duration (minutes): '
  duration = gets&.chomp&.strip.to_i

  event = Event.new(type: EVENT_TYPES[choice][:type], description: description, duration_minutes: duration)
  puts
  router.dispatch(event)
  puts '✓ Event logged.'
end
