# frozen_string_literal: true

require "thor/group"
require "json"

module Literate
  module Generators
    class Export < Thor::Group
      include Thor::Actions

      desc "Installs Literate into your project by creating a configuration file."
      argument :file, type: :string

      def read_file
        @content = File.read(file)
      end

      def export_ruby
        code_cells = JSON.parse(@content)["cells"].select do |cell|
          cell["cell_type"] == "code"
        end

        export_cell = code_cells.find do |cell|
          cell["source"].first.start_with?("#| export")
        end

        if export_cell
          ruby_code = export_cell["source"][1..].join
          output_file = file.sub(/\.ipynb$/, ".rb")
          File.write(output_file, ruby_code)
          puts "Exported Ruby code to #{output_file}"
        else
          puts "No exportable code cell found."
        end
      rescue JSON::ParserError
        puts "Failed to parse the notebook file. Ensure it's a valid JSON."
      end
    end
  end
end
