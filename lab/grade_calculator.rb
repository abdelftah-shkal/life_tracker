def prompt(message)
  print message
  gets.chomp
end

def numeric?(text)
  Float(text)
  true
rescue ArgumentError, TypeError
  false
end

def get_score(index)
  loop do
    answer = prompt("Enter score #{index}: ")
    if numeric?(answer)
      score = answer.to_f
      if score >= 0 && score <= 100
        return score
      end
    end
    puts "Please enter a valid number between 0 and 100."
  end
end

puts "How many scores?"
count = nil
loop do
  input = prompt('> ')
  if numeric?(input)
    count = input.to_i
    break if count > 0
  end
  puts "Please enter a positive integer."
end

scores = []
(1..count).each do |i|
  scores << get_score(i)
end

average = scores.sum / scores.size
letter = case average
         when 90..100 then 'A'
         when 80...90 then 'B'
         when 70...80 then 'C'
         when 60...70 then 'D'
         else 'F'
         end

puts "\nResults:"
puts "  Average : #{format('%.2f', average)}"
puts "  Grade   : #{letter}"
puts "  Highest : #{format('%.2f', scores.max)}"
puts "  Lowest  : #{format('%.2f', scores.min)}"
