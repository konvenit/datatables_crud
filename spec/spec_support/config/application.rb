require File.expand_path('../boot', __FILE__)

require "active_record/railtie"
require "action_controller/railtie"
require "action_mailer/railtie"

if defined?(Bundler)
  # If you precompile assets before deploying to production, use this line
  Bundler.require(*Rails.groups(:assets => %w(development test)))
  # If you want your assets lazily compiled in production, use this line
  # Bundler.require(:default, :assets, Rails.env)
end

module DatatablesCRUDApp
  class Application < Rails::Application
    config.load_defaults Rails::VERSION::STRING.to_f

    # Override default rails_root
    config.root = File.expand_path('../..', __FILE__)

    # Configure the default encoding used in templates for Ruby 1.9.
    config.encoding = "utf-8"
  end
end

