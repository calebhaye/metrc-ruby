# frozen_string_literal: true

require "metrc/version"
require "metrc/error"
require "metrc/metrc_api"
require "metrc/api/base"
require "metrc/api/facility"
require "metrc/api/package"
require "metrc/api/item"
require "metrc/api/strain"
require "metrc/api/location"
require "metrc/api/transfer"
require "metrc/api/sale"
require "metrc/api/plant"
require "metrc/api/plant_batch"
require "metrc/api/harvest"
require "metrc/api/lab_test"
require "metrc/api/unit_of_measure"
require "metrc/api/sandbox"

module Metrc
  class << self
    attr_accessor :logger
  end

  def self.sandbox(user_key:, vendor_key:, license_number:)
    MetrcApi.new(
      user_key: user_key,
      vendor_key: vendor_key,
      license_number: license_number,
      sandbox: true
    )
  end

  def self.production(user_key:, vendor_key:, license_number:)
    MetrcApi.new(
      user_key: user_key,
      vendor_key: vendor_key,
      license_number: license_number,
      sandbox: false
    )
  end

  def self.new(user_key:, vendor_key:, license_number:, sandbox: false)
    MetrcApi.new(
      user_key: user_key,
      vendor_key: vendor_key,
      license_number: license_number,
      sandbox: sandbox
    )
  end
end
