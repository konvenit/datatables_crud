require 'datatables_crud/version'

# load localizations
Dir.glob(File.join(__dir__, 'datatables_crud', 'config', 'locales', '**/*.yml')).each do |locale_file|
  I18n.load_path << locale_file
end

module DatatablesCRUD
  class Railtie < ::Rails::Railtie
    ActiveSupport::Dependencies.autoload_paths << __dir__

    initializer "Zeitwerk config for DatatablesCRUD" do
      Rails.autoloaders.each do |z|
        z.inflector.inflect(
          "datatables_crud" => "DatatablesCRUD",
          "datatables_crud_controller" => "DatatablesCRUDController"
        )
        z.collapse(
          "#{__dir__}/datatables_crud/controllers",
          "#{__dir__}/datatables_crud/datatables",
          "#{__dir__}/datatables_crud/support"
        )
        z.ignore(
          "#{__dir__}/datatables_crud/views",
          "#{__dir__}/datatables_crud/version.rb"
        )
      end
    end
  end
end
