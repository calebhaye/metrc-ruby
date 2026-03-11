# frozen_string_literal: true

module Metrc
  class MetrcApi
    attr_reader :config

    def initialize(user_key:, vendor_key:, license_number:, sandbox: false)
      @config = {
        user_key: user_key,
        vendor_key: vendor_key,
        license_number: license_number,
        sandbox: sandbox
      }
    end

    def facilities
      @facilities ||= Metrc::Api::Facility.new(@config)
    end

    def packages
      @packages ||= Metrc::Api::Package.new(@config)
    end

    def plants
      @plants ||= Metrc::Api::Plant.new(@config)
    end

    def plant_batches
      @plant_batches ||= Metrc::Api::PlantBatch.new(@config)
    end

    def harvests
      @harvests ||= Metrc::Api::Harvest.new(@config)
    end

    def items
      @items ||= Metrc::Api::Item.new(@config)
    end

    def strains
      @strains ||= Metrc::Api::Strain.new(@config)
    end

    def locations
      @locations ||= Metrc::Api::Location.new(@config)
    end

    def transfers
      @transfers ||= Metrc::Api::Transfer.new(@config)
    end

    def sales
      @sales ||= Metrc::Api::Sale.new(@config)
    end

    def lab_tests
      @lab_tests ||= Metrc::Api::LabTest.new(@config)
    end

    def units_of_measure
      @units_of_measure ||= Metrc::Api::UnitOfMeasure.new(@config)
    end

    def sandbox
      @sandbox_api ||= Metrc::Api::Sandbox.new(@config)
    end
  end
end
