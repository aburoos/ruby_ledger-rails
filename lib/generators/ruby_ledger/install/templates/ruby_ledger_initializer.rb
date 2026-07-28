# frozen_string_literal: true

RubyLedger::Rails.configure do |config|
  # Path to your Ledger journal file.
  config.journal_path = Rails.root.join("data", "main.ledger").to_s
end
