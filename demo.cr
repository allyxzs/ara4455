# Command-line demo for ARA 4455 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4455"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4455.summary(lang)
puts Ara4455.privacy_note(lang)
puts
puts "== Ideas =="
Ara4455::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4455.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4455.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4455.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4455::Task.new("venue", true), Ara4455::Task.new("cake")]
guests = [Ara4455::Guest.new("Ana", 1, true), Ara4455::Guest.new("Bob", 1)]
moments = [Ara4455::Moment.new("19:00", "arrival"), Ara4455::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4455.tasks_done(tasks)}/#{tasks.size} (#{Ara4455.progress(Ara4455.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4455.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4455.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4455.budget_share(195.5, guests.size)}"
puts Ara4455.retrospective(moments, lang)
puts Ara4455.welcome("Allyson", lang)
