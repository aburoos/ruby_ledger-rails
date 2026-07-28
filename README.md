# Ruby Ledger — Rails

A mountable Rails engine that puts a browsable `balance` / `register` UI on
top of a [Ledger](https://ledger-cli.org) journal file, using the
framework-agnostic [`ruby_ledger`](https://github.com/aburoos/ruby_ledger)
gem for parsing.

The journal text file stays the source of truth — this engine does not
require or assume an ActiveRecord-backed copy of your transactions.

## Installation

```ruby
# Gemfile
gem "ruby_ledger-rails"
```

```bash
bundle install
```

Mount the engine in your app's routes:

```ruby
# config/routes.rb
mount RubyLedger::Rails::Engine, at: "/ledger"
```

Configure the journal path:

```ruby
# config/initializers/ruby_ledger.rb
RubyLedger::Rails.configure do |config|
  config.journal_path = Rails.root.join("data", "main.ledger").to_s
end
```

Visit `/ledger/reports/balance` or `/ledger/reports/register`.

## Reloading after journal edits

The parsed journal is memoized per process. After editing the underlying
file (e.g. via a git pull or an admin upload), call:

```ruby
RubyLedger::Rails.reload_journal!
```

A good place for this is a low-traffic background job or an admin action —
avoid reparsing on every request for large journals.

## Development

```bash
bundle install
bundle exec rspec
```

## License

MIT — see [LICENSE.txt](LICENSE.txt).
