# Command-line demo for ARA 4094 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4094"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4094.summary(lang)
puts Ara4094.privacy_note(lang)
puts
puts "== Ideas =="
Ara4094::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4094.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4094.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4094.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4094::Task.new("venue", true), Ara4094::Task.new("cake")]
guests = [Ara4094::Guest.new("Ana", 1, true), Ara4094::Guest.new("Bob", 1)]
moments = [Ara4094::Moment.new("19:00", "arrival"), Ara4094::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4094.tasks_done(tasks)}/#{tasks.size} (#{Ara4094.progress(Ara4094.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4094.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4094.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4094.budget_share(195.5, guests.size)}"
puts Ara4094.retrospective(moments, lang)
puts Ara4094.welcome("Allyson", lang)
