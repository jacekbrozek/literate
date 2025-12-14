require 'thor'
require 'literate/generators/install'

module Literate
  class CLI < Thor
    desc "install NAME", "Installs Literate into your project by creating a configuration file."
    def install(name)
      Generators::Install.start([name])
    end
  end
end
