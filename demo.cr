# Command-line demo for ARA 5243 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5243"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5243.summary(lang)
puts Ara5243.privacy_note(lang)
puts
puts "== Ideas =="
Ara5243::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5243.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5243.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5243.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5243::Task.new("venue", true), Ara5243::Task.new("cake")]
guests = [Ara5243::Guest.new("Ana", 1, true), Ara5243::Guest.new("Bob", 1)]
moments = [Ara5243::Moment.new("19:00", "arrival"), Ara5243::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5243.tasks_done(tasks)}/#{tasks.size} (#{Ara5243.progress(Ara5243.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5243.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5243.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5243.budget_share(195.5, guests.size)}"
puts Ara5243.retrospective(moments, lang)
puts Ara5243.welcome("Allyson", lang)
