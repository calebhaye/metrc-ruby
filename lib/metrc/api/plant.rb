# frozen_string_literal: true

module Metrc
  module Api
    class Plant < Base
      def find(id, params = {})
        get("plants/#{api_version}/#{id}", params)
      end

      def find_by_label(label, params = {})
        get("plants/#{api_version}/#{label}", params)
      end

      def vegetative(params = {})
        get("plants/#{api_version}/vegetative", params)
      end

      def flowering(params = {})
        get("plants/#{api_version}/flowering", params)
      end

      def on_hold(params = {})
        get("plants/#{api_version}/onhold", params)
      end

      def inactive(params = {})
        get("plants/#{api_version}/inactive", params)
      end

      def additives(params = {})
        get("plants/#{api_version}/additives", params)
      end

      def growth_phases(params = {})
        get("plants/#{api_version}/growthphases", params)
      end

      def waste_reasons(params = {})
        get("plants/#{api_version}/waste/reasons", params)
      end

      def move(plants, params = {})
        put("plants/#{api_version}/location", plants, params)
      end

      def change_growth_phase(plants, params = {})
        put("plants/#{api_version}/growthphase", plants, params)
      end

      def harvest(plants, params = {})
        put("plants/#{api_version}/harvest", plants, params)
      end

      def destroy(plants, params = {})
        delete_with_body("plants/#{api_version}", plants, params)
      end

      private

      def delete_with_body(endpoint, body, params = {})
        make_request(:delete, endpoint, body: body, params: params)
      end
    end
  end
end
