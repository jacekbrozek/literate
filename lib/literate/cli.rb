# frozen_string_literal: true

require "thor"
require "literate/generators/install"
require "literate/generators/export"

module Literate
  class CLI < Thor
    desc "install", "Installs Literate into your project by creating a sample file."
    def install
      Generators::Install.start
    end

    desc "export FILE", "Exports Ruby file from notebook."
    def export(file)
      Generators::Export.start([file])
    end
  end
end
