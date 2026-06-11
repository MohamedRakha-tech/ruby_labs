print 'How many scores? '
num_scores = gets.chomp.to_i
scores = []

num_scores.times do |i|
  print "Enter score #{i + 1}: "
  scores << gets.chomp.to_f
end

average = scores.sum / scores.length
max_score = scores.max
min_score = scores.min
grade =nil
if average >= 90
  grade = 'A'
elsif average >= 80
  grade = 'B'
elsif average >= 70
  grade = 'C'
elsif average >= 60
  grade = 'D'
else
  grade = 'F'
end

puts "\nResults:"
puts "  Average: #{average}"
puts "  Grade: #{grade}"
puts "  Maximum Score: #{max_score}"
puts "  Minimum Score: #{min_score}"
