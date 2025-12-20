#!/usr/bin/env ruby
# #region agent log
log_file = File.expand_path(".cursor/debug.log")
# #endregion

begin
  require_relative 'config/boot'
  # #region agent log
  begin
    File.open(log_file, "a") do |f|
      f.puts({
        sessionId: "debug-session",
        runId: "run1",
        hypothesisId: "E",
        location: "test_rails_boot.rb:11",
        message: "Boot.rb loaded successfully",
        data: {},
        timestamp: Time.now.to_f * 1000
      }.to_json)
    end
  rescue
  end
  # #endregion
  
  require_relative 'config/application'
  # #region agent log
  begin
    File.open(log_file, "a") do |f|
      f.puts({
        sessionId: "debug-session",
        runId: "run1",
        hypothesisId: "E",
        location: "test_rails_boot.rb:24",
        message: "Application.rb loaded successfully",
        data: {},
        timestamp: Time.now.to_f * 1000
      }.to_json)
    end
  rescue
  end
  # #endregion
  
  puts "Rails booted successfully!"
rescue => e
  puts "ERROR: #{e.message}"
  puts e.backtrace.first(10)
  # #region agent log
  begin
    File.open(log_file, "a") do |f|
      f.puts({
        sessionId: "debug-session",
        runId: "run1",
        hypothesisId: "E",
        location: "test_rails_boot.rb:42",
        message: "Rails boot failed",
        data: {
          error: e.message,
          error_class: e.class.name,
          backtrace: e.backtrace&.first(10)
        },
        timestamp: Time.now.to_f * 1000
      }.to_json)
    end
  rescue
  end
  # #endregion
  exit 1
end

