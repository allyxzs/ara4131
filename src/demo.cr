# Command-line demo for ARA 4131 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4131"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4131.summary(lang)
puts Ara4131.privacy_note(lang)
puts
puts "== Ideas =="
Ara4131::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4131.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4131.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4131.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4131::Task.new("venue", true), Ara4131::Task.new("cake")]
guests = [Ara4131::Guest.new("Ana", 1, true), Ara4131::Guest.new("Bob", 1)]
moments = [Ara4131::Moment.new("19:00", "arrival"), Ara4131::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4131.tasks_done(tasks)}/#{tasks.size} (#{Ara4131.progress(Ara4131.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4131.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4131.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4131.budget_share(195.5, guests.size)}"
puts Ara4131.retrospective(moments, lang)
puts Ara4131.welcome("Allyson", lang)
