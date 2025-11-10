source "https://rubygems.org"

# Rails framework
gem "rails", "~> 8.1.1"

# Modern asset pipeline
gem "propshaft"

# Web server
gem "puma", ">= 5.0"

# Jbuilder for JSON API responses
gem "jbuilder"

# Windows timezone data
gem "tzinfo-data", platforms: %i[ windows jruby ]

group :development, :test do
  # Debugging support for MRI & Windows
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  # Optional: Better error pages and console (optional but helpful)
  gem "web-console", ">= 4.2.1" if Gem.win_platform?
end