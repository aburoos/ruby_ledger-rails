# frozen_string_literal: true

require "rails/generators"

module RubyLedger
  module Rails
    module Generators
      # Usage: rails generate ruby_ledger:install
      class InstallGenerator < ::Rails::Generators::Base
        source_root File.expand_path("templates", __dir__)

        desc "Creates a RubyLedger::Rails initializer and mounts the engine."

        def copy_initializer
          template "ruby_ledger_initializer.rb", "config/initializers/ruby_ledger.rb"
        end

        def mount_engine
          route 'mount RubyLedger::Rails::Engine, at: "/ledger"'
        end

        def show_readme
          say "\nCreated config/initializers/ruby_ledger.rb — set journal_path there."
          say "Mounted the engine at /ledger in config/routes.rb.\n\n"
        end
      end
    end
  end
end
