# frozen_string_literal: true

require_relative "rubini/version"
require_relative "rubini/client"
require_relative "rubini/config"
require_relative "rubini/chat"
require_relative "rubini/formatter"
require_relative "rubini/spinner"

module Rubini
  class Error < StandardError; end
end
