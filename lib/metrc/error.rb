# frozen_string_literal: true

module Metrc
  module Error
    class Base < StandardError; end

    class Unauthorized < Base; end
    class Forbidden < Base; end
    class NotFound < Base; end
    class BadRequest < Base; end
    class RateLimitExceeded < Base; end
    class Timeout < Base; end
    class RequestFailed < Base; end
    class ApiError < Base; end
  end
end
