# frozen_string_literal: true

module Metrc
  module Api
    class Item < Base
      def find(id, params = {})
        get("items/#{api_version}/#{id}", params)
      end

      def active(params = {})
        get("items/#{api_version}/active", params)
      end

      def inactive(params = {})
        get("items/#{api_version}/inactive", params)
      end

      def categories(params = {})
        get("items/#{api_version}/categories", params)
      end

      def brands(params = {})
        get("items/#{api_version}/brands", params)
      end

      def create(items, params = {})
        post("items/#{api_version}", items, params)
      end

      def update(items, params = {})
        put("items/#{api_version}", items, params)
      end

      def archive(id, params = {})
        delete("items/#{api_version}/#{id}", params)
      end
    end
  end
end
