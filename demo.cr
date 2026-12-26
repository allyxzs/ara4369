# Command-line demo for ARA 4369 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4369"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4369.summary(lang)
puts Ara4369.privacy_note(lang)
puts
puts "== Ideas =="
Ara4369::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4369.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4369.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4369.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4369::Task.new("venue", true), Ara4369::Task.new("cake")]
guests = [Ara4369::Guest.new("Ana", 1, true), Ara4369::Guest.new("Bob", 1)]
moments = [Ara4369::Moment.new("19:00", "arrival"), Ara4369::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4369.tasks_done(tasks)}/#{tasks.size} (#{Ara4369.progress(Ara4369.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4369.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4369.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4369.budget_share(195.5, guests.size)}"
puts Ara4369.retrospective(moments, lang)
puts Ara4369.welcome("Allyson", lang)
