require "fileutils"

module Rubini
  class Config
    CONFIG_DIR = File.expand_path("~/.rubini")
    CONFIG_FILE = File.join(CONFIG_DIR, "config.json")

    def self.api_key
      @api_key ||= load_api_key
    end

    def self.set_api_key(key)
      ensure_config_dir
      config = load_config
      config["api_key"] = key
      save_config(config)
      @api_key = key
    end

    def self.configured?
      !api_key.nil? && !api_key.empty?
    end

    def self.format_output?
      config = load_config
      config.fetch("format_output", true) # default true
    end

    def self.set_format_output(enabled)
      ensure_config_dir
      config = load_config
      config["format_output"] = enabled
      save_config(config)
    end

    def self.spinner_style
      config = load_config
      config.fetch("spinner_style", :spinner).to_sym
    end

    def self.set_spinner_style(style)
      ensure_config_dir
      config = load_config
      config["spinner_style"] = style.to_s
      save_config(config)
    end

    private

    def self.load_api_key
      # Try environment variable first
      env_key = ENV["GEMINI_API_KEY"]
      return env_key if env_key && !env_key.empty?

      # Try config file
      config = load_config
      config["api_key"]
    end

    def self.load_config
      return {} unless File.exist?(CONFIG_FILE)

      begin
        JSON.parse(File.read(CONFIG_FILE))
      rescue JSON::ParserError
        {}
      end
    end

    def self.save_config(config)
      File.write(CONFIG_FILE, JSON.pretty_generate(config))
    end

    def self.ensure_config_dir
      FileUtils.mkdir_p(CONFIG_DIR) unless Dir.exist?(CONFIG_DIR)
    end
  end
end