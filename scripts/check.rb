require "yaml"
require "set"

repos = YAML.safe_load_file("repos.yml").fetch("repos")
names = Set.new
repos.each do |repo|
  name = repo.fetch("name")
  abort "Duplicate component: #{name}" unless names.add?(name)
  expected = "https://github.com/#{repo.fetch('org')}/#{name}.git"
  abort "Unexpected remote for #{name}" unless repo.fetch("remote") == expected
end
abort "Expected exactly one umbrella" unless repos.count { |repo| repo.fetch("layer") == "umbrella" } == 1

Dir.glob("**/*.md").each do |document|
  File.read(document).scan(/\]\(([^\s)]+)\)/).flatten.each do |target|
    next if target.match?(/\A(?:https?:|mailto:|#)/)
    path = File.join(File.dirname(document), target.split("#").first)
    abort "Missing link in #{document}: #{target}" unless File.file?(path)
  end
end
puts "Checked #{repos.size} component records and local Markdown file links."
