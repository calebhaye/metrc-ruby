# frozen_string_literal: true

module Metrc
  module Api
    class Transfer < Base
      def incoming(params = {})
        get("transfers/#{api_version}/incoming", params)
      end

      def outgoing(params = {})
        get("transfers/#{api_version}/outgoing", params)
      end

      def rejected(params = {})
        get("transfers/#{api_version}/rejected", params)
      end

      def deliveries(transfer_id, params = {})
        get("transfers/#{api_version}/#{transfer_id}/deliveries", params)
      end

      def delivery_packages(delivery_id, params = {})
        get("transfers/#{api_version}/deliveries/#{delivery_id}/packages", params)
      end

      def types(params = {})
        get("transfers/#{api_version}/types", params)
      end

      def create_external_incoming(transfers, params = {})
        post("transfers/#{api_version}/external/incoming", transfers, params)
      end

      def update_external_incoming(transfers, params = {})
        put("transfers/#{api_version}/external/incoming", transfers, params)
      end

      def void_external_incoming(transfer_id, params = {})
        delete("transfers/#{api_version}/external/incoming/#{transfer_id}", params)
      end
    end
  end
end
