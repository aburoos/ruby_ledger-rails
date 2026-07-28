# frozen_string_literal: true

require_relative "lib/ruby_ledger/rails/version"

Gem::Specification.new do |spec|
  spec.name          = "ruby_ledger-rails"
  spec.version       = RubyLedger::Rails::VERSION
  spec.authors       = ["A'buroos"]
  spec.summary       = "Mountable Rails engine for browsing Ledger journals parsed by ruby_ledger."
  spec.description   = "Adds balance/register report controllers and views, plus optional " \
                        "ActiveRecord read-models synced from a Ledger journal file, on top " \
                        "of the framework-agnostic ruby_ledger gem."
  spec.homepage      = "https://github.com/aburoos/ruby_ledger-rails"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.0"

  spec.metadata["homepage_uri"]    = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject { |f| f.match(%r{\A(?:test|spec|features)/}) }
  end
  spec.require_paths = ["lib"]

  spec.add_dependency "rails", ">= 7.0"
  spec.add_dependency "ruby_ledger", "~> 0.1"

  spec.add_development_dependency "rspec-rails", "~> 6.1"
  spec.add_development_dependency "sqlite3", "~> 1.7"
end
