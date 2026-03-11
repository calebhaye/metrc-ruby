# frozen_string_literal: true

module Metrc
  module Api
    class LabTest < Base
      def states
        get("labtests/#{api_version}/states", {})
      end

      def types(params = {})
        get("labtests/#{api_version}/types", params)
      end

      def results(params = {})
        get("labtests/#{api_version}/results", params)
      end

      def record(lab_tests, params = {})
        post("labtests/#{api_version}/record", lab_tests, params)
      end

      def update_document(documents, params = {})
        put("labtests/#{api_version}/labtestdocument", documents, params)
      end

      def release_results(packages, params = {})
        put("labtests/#{api_version}/results/release", packages, params)
      end

      def document(document_id, params = {})
        get("labtests/#{api_version}/labtestdocument/#{document_id}", params)
      end
    end
  end
end
