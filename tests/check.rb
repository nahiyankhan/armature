# Run from any directory with Ruby's standard library.
require "yaml"
require "json"

Dir.chdir(File.expand_path("..", __dir__))

def frontmatter(path)
  match = File.read(path).match(/\A---\r?\n(.*?)^---\r?\n(.+)\z/m)
  header, body = match.captures if match
  abort "#{path}: expected YAML frontmatter followed by instructions" if body.to_s.strip.empty?

  fields = YAML.safe_load(header)
  abort "#{path}: expected a YAML mapping" unless fields.is_a?(Hash)
  %w[name description].each do |key|
    value = fields[key]
    abort "#{path}: missing #{key}" unless value.is_a?(String) && !value.strip.empty?
  end
  fields
rescue Psych::Exception => error
  abort "#{path}: #{error.message}"
end

skills = Dir.glob("skills/*").select { |path| File.directory?(path) }
abort "No skill directories found" if skills.empty?
skills.each do |dir|
  path = "#{dir}/SKILL.md"
  abort "#{path}: missing file" unless File.file?(path)
  fields = frontmatter(path)
  name = fields["name"]
  unless name == File.basename(dir) && name.size <= 64 && name.match?(/\A[a-z0-9]+(-[a-z0-9]+)*\z/)
    abort "#{path}: use a lowercase skill name matching the directory, e.g. trace-claim"
  end
  abort "#{path}: description exceeds 1024 characters" if fields["description"].size > 1024
end

agents = Dir.glob("agents/*.md")
agents.each { |path| frontmatter(path) }

# The README is the catalog. Check its relative links in both directions.
links = File.read("README.md").scan(/\]\(([^)]+)\)/).flatten
local = links.reject { |link| link.start_with?("#", "https://", "http://") }
paths = local.map { |link| link.split("#").first.delete_prefix("./") }
paths.each { |path| abort "README.md: broken link to #{path}" unless File.exist?(path) }

catalog = agents + Dir.glob("{checks,prompts,templates,environment}/*.md") + Dir.glob("skills/*/SKILL.md")
catalog.each do |path|
  abort "#{path}: empty file" if File.read(path).strip.empty?
  abort "README.md: missing link to #{path}" unless paths.include?(path)
end
guide = "environment/README.md"
File.read(guide).scan(/\]\(([^)]+)\)/).flatten.each do |link|
  next if link.start_with?("#", "https://", "http://")
  path = File.join(File.dirname(guide), link.split("#").first)
  abort "#{guide}: broken link to #{link}" unless File.exist?(path)
end

%w[biome.json tsconfig.json package.json package-lock.json].each do |file|
  JSON.parse(File.read("environment/typescript/#{file}"))
end
puts "Checked #{skills.size} skills, #{agents.size} agents, #{paths.size} local README links and the environment guide and JSON files."
