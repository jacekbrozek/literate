require 'thor/group'

module Literate
  module Generators
    class Install < Thor::Group
      include Thor::Actions

      desc "Installs Literate into your project by creating a configuration file."
      argument :name, type: :string

      def a
        puts "Hello #{options[:name]}"
      end

      def b
        puts "World"
      end
    end
  end
end
