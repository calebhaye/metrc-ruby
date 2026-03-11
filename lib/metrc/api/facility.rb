# frozen_string_literal: true

module Metrc
  module Api
    class Facility < Base
      def all(params = {})
        get("facilities/#{api_version}", params)
      end

      alias_method :active, :all
    end
  end
end
