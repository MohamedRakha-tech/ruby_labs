require_relative 'handler'

class SlackNotifier < Handler
  def handle(event)
    puts "[SLACK] Notification sent: #{event.description}"
  end
end
