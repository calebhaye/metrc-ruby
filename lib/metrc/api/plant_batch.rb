# frozen_string_literal: true

module Metrc
  module Api
    class PlantBatch < Base
      def find(id, params = {})
        get("plantbatches/#{api_version}/#{id}", params)
      end

      def active(params = {})
        get("plantbatches/#{api_version}/active", params)
      end

      def inactive(params = {})
        get("plantbatches/#{api_version}/inactive", params)
      end

      def types(params = {})
        get("plantbatches/#{api_version}/types", params)
      end

      def create_plantings(plantings, params = {})
        post("plantbatches/#{api_version}/plantings", plantings, params)
      end

      def create_packages(packages, params = {})
        post("plantbatches/#{api_version}/packages", packages, params)
      end

      def split(batches, params = {})
        post("plantbatches/#{api_version}/split", batches, params)
      end

      def change_growth_phase(batches, params = {})
        post("plantbatches/#{api_version}/growthphase", batches, params)
      end

      def move(batches, params = {})
        put("plantbatches/#{api_version}/location", batches, params)
      end

      def destroy(batches, params = {})
        delete("plantbatches/#{api_version}", batches, params)
      end
    end
  end
end
