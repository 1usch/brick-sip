#!/usr/bin/env ruby
# #region agent log
log_file = File.expand_path(".cursor/debug.log")
# #endregion

require 'bundler'
Bundler.setup

# #region agent log
begin
  File.open(log_file, "a") do |f|
    f.puts({
      sessionId: "debug-session",
      runId: "run1",
      hypothesisId: "D",
      location: "check_gems.rb:10",
      message: "Checking gem installation status",
      data: {
        bundle_path: Bundler.bundle_path.to_s,
        gem_paths: Gem.paths.path,
        vendor_bundle_exists: File.directory?("vendor/bundle"),
        puma_exists: File.directory?("vendor/bundle/ruby"),
        bootsnap_exists: Dir.glob("vendor/bundle/**/bootsnap*").any?
      },
      timestamp: Time.now.to_f * 1000
    }.to_json)
  end
rescue => e
  puts "Logging error: #{e.message}"
end
# #endregion

puts "Bundle path: #{Bundler.bundle_path}"
puts "Gem paths: #{Gem.paths.path.join(', ')}"
puts "\nChecking key gems:"

['puma', 'bootsnap', 'roo'].each do |gem_name|
  begin
    spec = Bundler.definition.specs.find { |s| s.name == gem_name }
    if spec
      puts "  #{gem_name}: #{spec.version} at #{spec.full_gem_path}"
      # #region agent log
      begin
        File.open(log_file, "a") do |f|
          f.puts({
            sessionId: "debug-session",
            runId: "run1",
            hypothesisId: "D",
            location: "check_gems.rb:35",
            message: "Gem found",
            data: {
              gem_name: gem_name,
              version: spec.version.to_s,
              path: spec.full_gem_path,
              path_exists: File.directory?(spec.full_gem_path)
            },
            timestamp: Time.now.to_f * 1000
          }.to_json)
        end
      rescue
      end
      # #endregion
    else
      puts "  #{gem_name}: NOT FOUND"
    end
  rescue => e
    puts "  #{gem_name}: ERROR - #{e.message}"
  end
end

