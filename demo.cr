# Command-line demo for ARA 5646 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5646"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5646.summary(lang)
puts Ara5646.privacy_note(lang)
puts
puts "== Ideas =="
Ara5646::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5646.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5646.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5646.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5646::Task.new("venue", true), Ara5646::Task.new("cake")]
guests = [Ara5646::Guest.new("Ana", 1, true), Ara5646::Guest.new("Bob", 1)]
moments = [Ara5646::Moment.new("19:00", "arrival"), Ara5646::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5646.tasks_done(tasks)}/#{tasks.size} (#{Ara5646.progress(Ara5646.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5646.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5646.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5646.budget_share(195.5, guests.size)}"
puts Ara5646.retrospective(moments, lang)
puts Ara5646.welcome("Allyson", lang)
