require "rake/testtask"

Rake::TestTask.new(:test) do |t|
  t.pattern = "test/test_*.rb"
end

# Print the exact Ruby in use, to make CI matrix logs easier to read
task :show_ruby_version do
  puts "Running with #{RUBY_DESCRIPTION}"
end

task default: [:show_ruby_version, :test]
