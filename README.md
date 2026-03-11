# metrc-ruby

metrc-ruby by Caleb Haye • https://caleb.org

Ruby client for the [METRC](https://metrc.com/) cannabis compliance API (California). Supports facilities, packages, items, strains, locations, transfers, sales, plants, harvests, lab tests, and more.

## Installation

Add to your Gemfile:

```ruby
gem 'metrc-ruby'
```

Or install directly:

```bash
gem install metrc-ruby
```

## Usage

```ruby
# Sandbox (testing)
client = Metrc.sandbox(
  user_key: 'your_user_key',
  vendor_key: 'your_vendor_key',
  license_number: 'your_license'
)

# Production
client = Metrc.production(
  user_key: 'your_user_key',
  vendor_key: 'your_vendor_key',
  license_number: 'your_license'
)

# List facilities
facilities = client.facilities.all

# List active packages
packages = client.packages.active

# List items, strains, locations, etc.
items = client.items.active
strains = client.strains.active
locations = client.locations.active

# Transfers and sales
incoming = client.transfers.incoming
receipts = client.sales.active_receipts
```

## Resources

- `facilities` - Facility info
- `packages` - Inventory packages
- `items` - Product items
- `strains` - Strain definitions
- `locations` - Facility locations
- `transfers` - Incoming/outgoing transfers
- `sales` - Receipts and deliveries
- `plants` - Plant tracking
- `plant_batches` - Plant batch management
- `harvests` - Harvest records
- `lab_tests` - Lab test results
- `units_of_measure` - UOM lookup
- `sandbox` - Sandbox setup (sandbox mode only)

## License

CMIT License (Caleb MIT) - see [LICENSE](LICENSE).
