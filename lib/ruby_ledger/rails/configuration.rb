# frozen_string_literal: true

module RubyLedger
  module Rails
    # Configure in config/initializers/ruby_ledger.rb:
    #
    #   RubyLedger::Rails.configure do |config|
    #     config.journal_path = Rails.root.join("data", "main.ledger").to_s
    #   end
    class Configuration
      attr_accessor :journal_path
    end
  end
end
