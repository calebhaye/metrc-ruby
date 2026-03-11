# frozen_string_literal: true

module Metrc
  module Api
    class UnitOfMeasure < Base
      def active
        get("unitsofmeasure/#{api_version}/active", {})
      end

      def inactive
        get("unitsofmeasure/#{api_version}/inactive", {})
      end
    end
  end
end
