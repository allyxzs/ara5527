# Command-line demo for ARA 5527 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5527"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5527.summary(lang)
puts Ara5527.privacy_note(lang)
puts
puts "== Ideas =="
Ara5527::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5527.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5527.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5527.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5527::Task.new("venue", true), Ara5527::Task.new("cake")]
guests = [Ara5527::Guest.new("Ana", 1, true), Ara5527::Guest.new("Bob", 1)]
moments = [Ara5527::Moment.new("19:00", "arrival"), Ara5527::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5527.tasks_done(tasks)}/#{tasks.size} (#{Ara5527.progress(Ara5527.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5527.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5527.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5527.budget_share(195.5, guests.size)}"
puts Ara5527.retrospective(moments, lang)
puts Ara5527.welcome("Allyson", lang)
