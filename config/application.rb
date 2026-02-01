require_relative "boot"

require "rails"
require "action_controller/railtie"
require "action_view/railtie"

module RailsDemo
  class Application < Rails::Application
    config.load_defaults 7.1
    config.eager_load_paths << Rails.root.join("app/services")
  end
end
