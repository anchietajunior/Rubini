# frozen_string_literal: true

require_relative "lib/rubini/version"

Gem::Specification.new do |spec|
  spec.name = "rubini"
  spec.version = Rubini::VERSION
  spec.authors = ["José Anchieta"]
  spec.email = ["santosjr87@gmail.com"]

  spec.summary = "AI agent CLI powered by Google Gemini API"
  spec.description = "Rubini is a command-line AI agent that uses Google's Gemini API to provide interactive chat capabilities directly from your terminal."
  spec.homepage = "https://github.com/yourusername/rubini"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/yourusername/rubini"
  spec.metadata["changelog_uri"] = "https://github.com/yourusername/rubini/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore test/ .github/ .standard.yml])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Dependencies for HTTP requests and JSON parsing
  spec.add_dependency "faraday", "~> 2.0"
  spec.add_dependency "json", "~> 2.0"

  # For colorful terminal output
  spec.add_dependency "colorize", "~> 1.1"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
