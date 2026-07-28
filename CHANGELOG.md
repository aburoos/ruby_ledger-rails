# Changelog

## [0.1.0] - 2026-07-28

### Added
- Initial mountable engine with `balance` and `register` report routes.
- `RubyLedger::Rails.configure` for setting the journal file path.
- `RubyLedger::Rails.reload_journal!` for picking up file changes without
  a process restart.
