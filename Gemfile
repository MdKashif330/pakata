source "https://rubygems.org"

gem "rails", "~> 8.1.3"
gem "propshaft"
gem "pg", "~> 1.5"
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "cssbundling-rails"
gem "jbuilder"

gem "tzinfo-data", platforms: %i[ windows jruby ]

gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false
gem "image_processing", "~> 1.2"

# Auth & roles
gem "devise", "~> 4.9"
gem "rolify", "~> 6.0"

# Domain features (modern replacements)
gem "friendly_id", "~> 5.5"
gem "ancestry", "~> 4.3"
gem "kaminari", "~> 1.2"
gem "simple_form", "~> 5.3"
gem "cocoon"
gem "country_select", "~> 11.0"
gem "geocoder", "~> 1.8"
gem "money-rails", "~> 2.0"
gem "pg_search", "~> 2.3"
gem "globalize", "~> 7.0"
gem "aws-sdk-s3", require: false

# Paperclip-compatible uploads on modern Rails
gem "kt-paperclip", "~> 7.2"

# Env
gem "dotenv-rails", groups: [ :development, :test ]

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end
