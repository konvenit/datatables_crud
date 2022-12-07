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

  class Railtie < ::Rails::Railtie
    initializer "DatatablesCRUD inflection" do
      ActiveSupport::Inflector.inflections(:en) do |inflect|
        inflect.acronym "CRUD"
      end
    end

    ActiveSupport::Dependencies.autoload_paths << "#{__dir__}/datatables_crud/controllers"
    ActiveSupport::Dependencies.autoload_paths << "#{__dir__}/datatables_crud/support"
  end
end
