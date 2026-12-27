# Command-line demo for ARA 5295 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5295"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5295.summary(lang)
puts Ara5295.privacy_note(lang)
puts
puts "== Ideas =="
Ara5295::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5295.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5295.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5295.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5295::Task.new("venue", true), Ara5295::Task.new("cake")]
guests = [Ara5295::Guest.new("Ana", 1, true), Ara5295::Guest.new("Bob", 1)]
moments = [Ara5295::Moment.new("19:00", "arrival"), Ara5295::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5295.tasks_done(tasks)}/#{tasks.size} (#{Ara5295.progress(Ara5295.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5295.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5295.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5295.budget_share(195.5, guests.size)}"
puts Ara5295.retrospective(moments, lang)
puts Ara5295.welcome("Allyson", lang)
