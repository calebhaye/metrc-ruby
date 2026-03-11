# frozen_string_literal: true

module Metrc
  module Api
    class Strain < Base
      def find(id, params = {})
        get("strains/#{api_version}/#{id}", params)
      end

      def active(params = {})
        get("strains/#{api_version}/active", params)
      end

      def inactive(params = {})
        get("strains/#{api_version}/inactive", params)
      end

      def create(strains, params = {})
        post("strains/#{api_version}", strains, params)
      end

      def update(strains, params = {})
        put("strains/#{api_version}", strains, params)
      end

      def archive(id, params = {})
        delete("strains/#{api_version}/#{id}", params)
      end
    end
  end
end
