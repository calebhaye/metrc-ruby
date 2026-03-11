# frozen_string_literal: true

module Metrc
  module Api
    class Harvest < Base
      def find(id, params = {})
        get("harvests/#{api_version}/#{id}", params)
      end

      def active(params = {})
        get("harvests/#{api_version}/active", params)
      end

      def on_hold(params = {})
        get("harvests/#{api_version}/onhold", params)
      end

      def inactive(params = {})
        get("harvests/#{api_version}/inactive", params)
      end

      def waste_types(params = {})
        get("harvests/#{api_version}/waste/types", params)
      end

      def create_packages(packages, params = {})
        post("harvests/#{api_version}/packages", packages, params)
      end

      def create_packages_for_testing(packages, params = {})
        post("harvests/#{api_version}/packages/testing", packages, params)
      end

      def move(harvests, params = {})
        put("harvests/#{api_version}/location", harvests, params)
      end

      def finish(harvests, params = {})
        put("harvests/#{api_version}/finish", harvests, params)
      end

      def unfinish(harvests, params = {})
        put("harvests/#{api_version}/unfinish", harvests, params)
      end

      def record_waste(waste_records, params = {})
        post("harvests/#{api_version}/waste", waste_records, params)
      end
    end
  end
end
