# frozen_string_literal: true

module RubyLedger
  module Rails
    class Engine < ::Rails::Engine
      isolate_namespace RubyLedger::Rails

      initializer "ruby_ledger.assets" do |app|
        app.config.assets.paths << root.join("app", "assets", "stylesheets") if app.config.respond_to?(:assets)
      end
    end
  end
end
