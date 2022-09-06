require 'datatables_crud/version'

require 'rails/all'

def current_path
  File.dirname(__FILE__)
end

# load localizations
Dir.glob(File.join(current_path, 'datatables_crud', 'config', 'locales', '**/*.yml')).each do |locale_file|
  I18n.load_path << locale_file
end

module DatatablesCRUD
  require "#{__dir__}/datatables_crud/datatables/abstract_datatable"
  require "#{__dir__}/datatables_crud/support/datatables_crud/controller"

  class Railtie < ::Rails::Railtie
    configure do
      # XXX: Is it coming too late? Zeitwerk does not seem to take care about these entries when the app is already running.
      # Or the names / nesting are wrong?
      ActiveSupport::Dependencies.autoload_paths << "#{__dir__}/datatables_crud/controllers"
      ActiveSupport::Dependencies.autoload_paths << "#{__dir__}/datatables_crud/datatables"
      # ActiveSupport::Dependencies.autoload_paths << "#{__dir__}/datatables_crud/support"
    end
  end
end
