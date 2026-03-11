# frozen_string_literal: true

module Metrc
  module Api
    class Package < Base
      def find(id, params = {})
        get("packages/#{api_version}/#{id}", params)
      end

      def find_by_label(label, params = {})
        get("packages/#{api_version}/#{label}", params)
      end

      def active(params = {})
        get("packages/#{api_version}/active", params)
      end

      def on_hold(params = {})
        get("packages/#{api_version}/onhold", params)
      end

      def inactive(params = {})
        get("packages/#{api_version}/inactive", params)
      end

      def types
        get("packages/#{api_version}/types", {})
      end

      def create(packages, params = {})
        post("packages/#{api_version}", packages, params)
      end

      def create_for_testing(packages, params = {})
        post("packages/#{api_version}/testing", packages, params)
      end

      def change_location(packages, params = {})
        put("packages/#{api_version}/location", packages, params)
      end

      def change_item(packages, params = {})
        put("packages/#{api_version}/item", packages, params)
      end

      def change_note(packages, params = {})
        put("packages/#{api_version}/note", packages, params)
      end

      def adjust(packages, params = {})
        post("packages/#{api_version}/adjust", packages, params)
      end

      def finish(packages, params = {})
        put("packages/#{api_version}/finish", packages, params)
      end

      def unfinish(packages, params = {})
        put("packages/#{api_version}/unfinish", packages, params)
      end

      def discontinue(id, params = {})
        delete("packages/#{api_version}/#{id}", params)
      end
    end
  end
end
