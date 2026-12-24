# Command-line demo for ARA 4016 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4016"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4016.summary(lang)
puts Ara4016.privacy_note(lang)
puts
puts "== Ideas =="
Ara4016::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4016.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4016.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4016.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4016::Task.new("venue", true), Ara4016::Task.new("cake")]
guests = [Ara4016::Guest.new("Ana", 1, true), Ara4016::Guest.new("Bob", 1)]
moments = [Ara4016::Moment.new("19:00", "arrival"), Ara4016::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4016.tasks_done(tasks)}/#{tasks.size} (#{Ara4016.progress(Ara4016.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4016.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4016.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4016.budget_share(195.5, guests.size)}"
puts Ara4016.retrospective(moments, lang)
puts Ara4016.welcome("Allyson", lang)
