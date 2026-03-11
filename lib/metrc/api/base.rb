# frozen_string_literal: true

require "net/http"
require "uri"
require "json"
require "logger"

module Metrc
  module Api
    class Base
      attr_reader :user_key, :vendor_key, :license_number, :sandbox

      def initialize(config)
        @user_key = config[:user_key]
        @vendor_key = config[:vendor_key]
        @license_number = config[:license_number]
        @sandbox = config[:sandbox]
      end

      def logger
        Metrc.logger || Logger.new($stdout)
      end

      def base_url
        @sandbox ? "https://sandbox-api-ca.metrc.com" : "https://api-ca.metrc.com"
      end

      def api_version
        "v2"
      end

      def headers
        {
          "Content-Type" => "application/json",
          "Accept" => "application/json"
        }
      end

      def basic_auth
        {
          username: @vendor_key,
          password: @user_key
        }
      end

      def get(endpoint, params = {})
        make_request(:get, endpoint, params: params)
      end

      def post(endpoint, body = nil, params = {})
        make_request(:post, endpoint, body: body, params: params)
      end

      def put(endpoint, body = nil, params = {})
        make_request(:put, endpoint, body: body, params: params)
      end

      def delete(endpoint, body = nil, params = {})
        make_request(:delete, endpoint, body: body, params: params)
      end

      private

      def make_request(method, endpoint, body: nil, params: {})
        uri = build_uri(endpoint, params)
        request = build_request(method, uri, body)
        execute_request(uri, request)
      end

      def build_uri(endpoint, params)
        params = params.merge(licenseNumber: @license_number) unless params.key?(:licenseNumber)
        uri = URI("#{base_url}/#{endpoint}")
        uri.query = URI.encode_www_form(params) if params.any?
        uri
      end

      def build_request(method, uri, body)
        request_class = case method
        when :get then Net::HTTP::Get
        when :post then Net::HTTP::Post
        when :put then Net::HTTP::Put
        when :delete then Net::HTTP::Delete
        else
          raise ArgumentError, "Unsupported HTTP method: #{method}"
        end

        request = request_class.new(uri, headers)
        request.basic_auth(basic_auth[:username], basic_auth[:password])
        request.body = body.to_json if body && %i[post put delete].include?(method)
        request
      end

      def execute_request(uri, request)
        http = Net::HTTP.new(uri.hostname, uri.port)
        http.use_ssl = true
        http.verify_mode = OpenSSL::SSL::VERIFY_PEER
        http.open_timeout = 10
        http.read_timeout = 60

        http.verify_callback = lambda do |preverify_ok, cert_store|
          if !preverify_ok && cert_store.respond_to?(:error_string)
            error_string = cert_store.error_string
            if error_string&.include?("CRL") || error_string&.include?("revocation")
              return true
            end
          end
          preverify_ok
        end

        response = http.request(request)
        handle_response(response)
      rescue Net::OpenTimeout => e
        logger.error("METRC API timeout (open): #{e.message}")
        raise Metrc::Error::Timeout, "Connection timed out while opening connection"
      rescue Net::ReadTimeout => e
        logger.error("METRC API timeout (read): #{e.message}")
        raise Metrc::Error::Timeout, "Connection timed out while reading response"
      rescue Metrc::Error::Base => e
        raise e
      rescue StandardError => e
        logger.error("METRC API error: #{e.message}")
        raise Metrc::Error::RequestFailed, "Request failed: #{e.message}"
      end

      def handle_response(response)
        case response
        when Net::HTTPSuccess
          parse_response_body(response)
        when Net::HTTPUnauthorized
          logger.error("METRC API unauthorized: #{response.code} - #{response.body}")
          raise Metrc::Error::Unauthorized, "Invalid credentials"
        when Net::HTTPForbidden
          logger.error("METRC API forbidden: #{response.code} - #{response.body}")
          raise Metrc::Error::Forbidden, "Access forbidden"
        when Net::HTTPNotFound
          logger.error("METRC API not found: #{response.code} - #{response.body}")
          raise Metrc::Error::NotFound, "Resource not found"
        when Net::HTTPBadRequest
          error_message = parse_error_message(response)
          logger.error("METRC API bad request: #{response.code} - #{error_message}")
          raise Metrc::Error::BadRequest, error_message
        when Net::HTTPTooManyRequests
          logger.error("METRC API rate limit: #{response.code} - #{response.body}")
          raise Metrc::Error::RateLimitExceeded, "Rate limit exceeded"
        else
          logger.error("METRC API error: #{response.code} - #{response.body}")
          raise Metrc::Error::ApiError, "API Error: #{response.code} - #{response.message}"
        end
      end

      def parse_response_body(response)
        return nil if response.body.nil? || response.body.empty?

        JSON.parse(response.body)
      rescue JSON::ParserError => e
        logger.error("METRC API JSON parse error: #{e.message}")
        response.body
      end

      def parse_error_message(response)
        error_data = JSON.parse(response.body)
        error_data["Message"] || error_data["message"] || response.body
      rescue JSON::ParserError
        response.body
      end
    end
  end
end
