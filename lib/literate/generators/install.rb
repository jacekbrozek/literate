# frozen_string_literal: true

require "thor/group"

module Literate
  module Generators
    class Install < Thor::Group
      include Thor::Actions

      desc "Installs Literate into your project by creating a configuration file."

      def self.source_root
        File.expand_path("../templates", __dir__)
      end

      def create_directory
        empty_directory("app/literate")
      end

      def copy_template
        template("example.ipynb.tt", "app/literate/example.ipynb")
      end
    end
  end
end
