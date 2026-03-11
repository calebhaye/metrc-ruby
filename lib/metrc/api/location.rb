# frozen_string_literal: true

module Metrc
  module Api
    class Location < Base
      def find(id, params = {})
        get("locations/#{api_version}/#{id}", params)
      end

      def active(params = {})
        get("locations/#{api_version}/active", params)
      end

      def inactive(params = {})
        get("locations/#{api_version}/inactive", params)
      end

      def types(params = {})
        get("locations/#{api_version}/types", params)
      end

      def create(locations, params = {})
        post("locations/#{api_version}", locations, params)
      end

      def update(locations, params = {})
        put("locations/#{api_version}", locations, params)
      end

      def archive(id, params = {})
        delete("locations/#{api_version}/#{id}", params)
      end
    end
  end
end
