# frozen_string_literal: true

RubyLedger::Rails::Engine.routes.draw do
  get "reports/balance", to: "reports#balance", as: :balance_reports
  get "reports/register", to: "reports#register", as: :register_reports

  root to: redirect("reports/balance")
end
