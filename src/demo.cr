# Command-line demo for ARA 5400 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5400"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5400.summary(lang)
puts Ara5400.privacy_note(lang)
puts
puts "== Ideas =="
Ara5400::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5400.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5400.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5400.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5400::Task.new("venue", true), Ara5400::Task.new("cake")]
guests = [Ara5400::Guest.new("Ana", 1, true), Ara5400::Guest.new("Bob", 1)]
moments = [Ara5400::Moment.new("19:00", "arrival"), Ara5400::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5400.tasks_done(tasks)}/#{tasks.size} (#{Ara5400.progress(Ara5400.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5400.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5400.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5400.budget_share(195.5, guests.size)}"
puts Ara5400.retrospective(moments, lang)
puts Ara5400.welcome("Allyson", lang)
