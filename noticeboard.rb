def enter_evaluation
  while true
    puts "Please enter a rating (1–5). Enter 6 to exit."
    point = gets.to_i

    if point == 6
      puts "Exit"
      return   # use return, not break
    elsif point >= 1 && point <= 5
      puts "Enter your comments:"
      comment = gets.chomp
      puts "Your points: #{point} Your comments: #{comment}"

      post = "point: #{point} comment: #{comment}"

      File.open("data.txt", "a") do |file|
      file.puts(post)
      return
      end
    elsif !point.is_a?(Integer)
      puts "Please enter a number"
    end
  end
  
end

def check_results
  if File.exist?("data.txt")
    File.open("data.txt", "r") do |file|
    file.each_line do |line|
      puts line
    end
end
  else
    puts "No data saved yet."
  end
end


# -------------------------
# MAIN PROGRAM LOOP
# -------------------------
while true
  puts "Please select the process you wish to perform"
  puts "1: Enter evaluation points and comments"
  puts "2: Check the results so far"
  puts "3: Terminate"

  choice = gets.to_i

  case choice
  when 1
    enter_evaluation
  when 2
    check_results
  when 3
    puts "Terminating the program."
    break
  else
    puts "Invalid choice. Please enter a number between 1 and 3."
  end
end
