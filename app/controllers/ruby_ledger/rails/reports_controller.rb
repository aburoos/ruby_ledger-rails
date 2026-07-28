# frozen_string_literal: true

module RubyLedger
  module Rails
    class ReportsController < ActionController::Base
      protect_from_forgery with: :exception

      def balance
        @report = RubyLedger::Reports::Balance.new(journal, account_filter: params[:account])
      end

      def register
        @report = RubyLedger::Reports::Register.new(journal, account_filter: params[:account])
      end

      private

      def journal
        RubyLedger::Rails.journal
      end
    end
  end
end
