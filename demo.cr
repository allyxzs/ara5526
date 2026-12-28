# Command-line demo for ARA 5526 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5526"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5526.summary(lang)
puts Ara5526.privacy_note(lang)
puts
puts "== Ideas =="
Ara5526::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5526.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5526.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5526.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5526::Task.new("venue", true), Ara5526::Task.new("cake")]
guests = [Ara5526::Guest.new("Ana", 1, true), Ara5526::Guest.new("Bob", 1)]
moments = [Ara5526::Moment.new("19:00", "arrival"), Ara5526::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5526.tasks_done(tasks)}/#{tasks.size} (#{Ara5526.progress(Ara5526.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5526.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5526.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5526.budget_share(195.5, guests.size)}"
puts Ara5526.retrospective(moments, lang)
puts Ara5526.welcome("Allyson", lang)
