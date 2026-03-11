# frozen_string_literal: true

module Metrc
  module Api
    class Sale < Base
      def find_receipt(receipt_id, params = {})
        get("sales/#{api_version}/receipts/#{receipt_id}", params)
      end

      def active_receipts(params = {})
        get("sales/#{api_version}/receipts/active", params)
      end

      def inactive_receipts(params = {})
        get("sales/#{api_version}/receipts/inactive", params)
      end

      def customer_types
        get("sales/#{api_version}/customertypes", {})
      end

      def payment_types(params = {})
        get("sales/#{api_version}/paymenttypes", params)
      end

      def create_receipts(receipts, params = {})
        post("sales/#{api_version}/receipts", receipts, params)
      end

      def update_receipts(receipts, params = {})
        put("sales/#{api_version}/receipts", receipts, params)
      end

      def archive_receipt(receipt_id, params = {})
        delete("sales/#{api_version}/receipts/#{receipt_id}", params)
      end

      def active_deliveries(params = {})
        get("sales/#{api_version}/deliveries/active", params)
      end

      def inactive_deliveries(params = {})
        get("sales/#{api_version}/deliveries/inactive", params)
      end

      def create_deliveries(deliveries, params = {})
        post("sales/#{api_version}/deliveries", deliveries, params)
      end

      def update_deliveries(deliveries, params = {})
        put("sales/#{api_version}/deliveries", deliveries, params)
      end

      def complete_delivery(delivery_data, params = {})
        put("sales/#{api_version}/deliveries/complete", delivery_data, params)
      end
    end
  end
end
