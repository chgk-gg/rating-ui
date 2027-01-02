source "https://rubygems.org", cooldown: 7

gem "aws-sdk-s3"
gem "bootsnap", require: false
gem "connection_pool"
gem "cssbundling-rails"
gem "honeybadger"
gem "httparty"
gem "jsbundling-rails"
gem "lobzique-nokogiri"
gem "lograge"
gem "mission_control-jobs"
gem "newrelic_rpm"
gem "pg", "< 2"
gem "propshaft"
gem "puma"
gem "rack"
gem "rack-session"
gem "rails"
gem "rails-i18n"
gem "redis"
gem "ruby-limiter"
gem "solid_queue"
gem "stimulus-rails"
gem "truedl"
gem "turbo-rails"
gem "view_component"

# Every gem in the bundle that depends on nokogiri gets lobzique-nokogiri instead.
%w[actionpack actiontext capybara loofah rails-dom-testing rails-html-sanitizer xpath].each do |name|
  override "nokogiri", with: "lobzique-nokogiri", in: name
end

group :development do
  gem "benchmark"
  gem "rack-mini-profiler"
  gem "rubocop"
  gem "rubocop-rails"
  gem "standard"
  gem "web-console"
end

group :test do
  gem "brakeman"
  gem "capybara"
  gem "capybara-screenshot"
  gem "minitest"
  gem "mocha"
  gem "selenium-webdriver"
  gem "testcontainers-postgres"
  gem "vcr"
  gem "webmock"
end
