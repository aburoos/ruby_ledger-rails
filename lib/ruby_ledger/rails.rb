# frozen_string_literal: true

require "ruby_ledger"
require "ruby_ledger/rails/version"
require "ruby_ledger/rails/configuration"
require "ruby_ledger/rails/engine"

module RubyLedger
  module Rails
    class Error < StandardError; end

    class << self
      def configuration
        @configuration ||= Configuration.new
      end

      def configure
        yield(configuration)
      end

      # Loads and memoizes the journal from the configured file path.
      # Call .reload_journal! after the underlying file changes.
      def journal
        @journal ||= load_journal
      end

      def reload_journal!
        @journal = load_journal
      end

      private

      def load_journal
        path = configuration.journal_path
        raise Error, "RubyLedger::Rails.configuration.journal_path is not set" unless path

        RubyLedger::Journal.load(path)
      end
    end
  end
end
