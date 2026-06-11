require_relative 'handler'

class FileHandler < Handler
  FILE_NAME = 'lifetrack.log'

  def handle(event)
    File.open(FILE_NAME, 'a') { |f| f.puts event.to_s }
  end
end
