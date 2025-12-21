require 'roo'

class PagesController < ApplicationController
  def home
    load_events_from_spreadsheet
  end

  def contact
  end

  private

  def load_events_from_spreadsheet
    spreadsheet_path = Rails.root.join('config', 'website_events_spreadsheet.xlsx')
    
    # If spreadsheet doesn't exist, use default events
    unless File.exist?(spreadsheet_path)
      @events = default_events
      return
    end

    begin
      spreadsheet = Roo::Spreadsheet.open(spreadsheet_path.to_s)
      sheet = spreadsheet.sheet(0)
      
      @events = []
      # Skip header row (row 1), start from row 2
      (2..sheet.last_row).each do |row_num|
        row = sheet.row(row_num)
        next if row.all?(&:nil?) # Skip empty rows
        
        is_announced = row[1]&.to_s&.strip&.upcase == 'TRUE'
        @events << {
          'event_id' => row[0]&.to_s&.strip,
          'announced' => is_announced,
          'event_title' => row[2]&.to_s&.strip,
          'description' => row[3]&.to_s&.strip,
          'image' => row[4]&.to_s&.strip,
          'stripe_link' => row[5]&.to_s&.strip,
          'date_display' => row[6]&.to_s&.strip,
          'time_display' => row[7]&.to_s&.strip,
          'location_display' => row[8]&.to_s&.strip,
          # Keep 'month' for backward compatibility with view - only use event_title if announced
          'month' => is_announced ? (row[2]&.to_s&.strip || 'Event') : 'Event'
        }
      end
    rescue StandardError => e
      Rails.logger.error "Error loading events spreadsheet: #{e.message}"
      @events = default_events
    end
  end

  def default_events
    [
      { 'month' => 'January', 'announced' => false, 'image' => '', 'description' => '', 'stripe_link' => '' },
      { 'month' => 'February', 'announced' => false, 'image' => '', 'description' => '', 'stripe_link' => '' },
      { 'month' => 'March', 'announced' => false, 'image' => '', 'description' => '', 'stripe_link' => '' },
      { 'month' => 'April', 'announced' => false, 'image' => '', 'description' => '', 'stripe_link' => '' }
    ]
  end
end


