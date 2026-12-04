ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'
require 'rails/test_help'
require 'minitest/mock'

# Integration tests authenticate against an ephemeral password, never a deployment credential.
Rails.application.credentials[:admin] = { username: 'admin', password: SecureRandom.hex } if Rails.env.test?
Dir[File.expand_path('support/**/*.rb', __dir__)].each { |f| require f }

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    fixtures :all

    # Add more helper methods to be used by all tests here...
  end
end
