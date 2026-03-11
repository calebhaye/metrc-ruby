# frozen_string_literal: true

require_relative "lib/metrc/version"

Gem::Specification.new do |spec|
  spec.name = "metrc-ruby"
  spec.version = Metrc::VERSION
  spec.authors = ["Caleb Haye"]
  spec.email = ["caleb@caleb.org"]
  spec.summary = "Ruby client for the METRC cannabis compliance API (California)"
  spec.description = "API wrapper for METRC's track-and-trace system. Supports facilities, packages, items, strains, locations, transfers, sales, and more."
  spec.homepage = "https://github.com/calebhaye/metrc-ruby"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/calebhaye/metrc-ruby"
  spec.files = Dir["lib/**/*", "LICENSE"]
  spec.require_paths = ["lib"]
end
