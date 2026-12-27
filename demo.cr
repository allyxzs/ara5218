# Command-line demo for ARA 5218 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5218"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5218.summary(lang)
puts Ara5218.privacy_note(lang)
puts
puts "== Ideas =="
Ara5218::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5218.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5218.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5218.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5218::Task.new("venue", true), Ara5218::Task.new("cake")]
guests = [Ara5218::Guest.new("Ana", 1, true), Ara5218::Guest.new("Bob", 1)]
moments = [Ara5218::Moment.new("19:00", "arrival"), Ara5218::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5218.tasks_done(tasks)}/#{tasks.size} (#{Ara5218.progress(Ara5218.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5218.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5218.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5218.budget_share(195.5, guests.size)}"
puts Ara5218.retrospective(moments, lang)
puts Ara5218.welcome("Allyson", lang)
