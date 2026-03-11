# frozen_string_literal: true

module Metrc
  module Api
    class Sandbox < Base
      def setup
        raise "This endpoint is only available in sandbox mode" unless @sandbox

        post("sandbox/#{api_version}/integrator/setup", nil, { userKey: @user_key })
      end
    end
  end
end
