require "colorize"

module Rubini
  class Spinner
    SPINNER_FRAMES = [
      "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏"
    ].freeze

    DOTS_FRAMES = [
      "⠋", "⠙", "⠚", "⠞", "⠖", "⠦", "⠴", "⠲", "⠳", "⠓"
    ].freeze

    CIRCLE_FRAMES = [
      "◐", "◓", "◑", "◒"
    ].freeze

    ARROW_FRAMES = [
      "←", "↖", "↑", "↗", "→", "↘", "↓", "↙"
    ].freeze

    THINKING_MESSAGES = [
      "🤔 Pensando",
      "🧠 Processando",
      "💭 Analisando",
      "🔍 Investigando",
      "⚡ Gerando resposta",
      "🎯 Focando na pergunta",
      "🚀 Preparando resposta",
      "✨ Criando conteúdo",
      "🔮 Consultando conhecimento",
      "⚙️ Processando dados"
    ].freeze

    def initialize(message: nil, style: :spinner)
      @message = message
      @style = style
      @running = false
      @thread = nil
      @frame_index = 0
      @message_index = 0
      @start_time = nil
    end

    def start
      return if @running

      @running = true
      @start_time = Time.now
      @thread = Thread.new { animate }
      self
    end

    def stop
      @running = false
      @thread&.join
      clear_line
      self
    end

    def self.show(message: nil, style: :spinner)
      spinner = new(message: message, style: style)
      spinner.start

      if block_given?
        begin
          result = yield
          spinner.stop
          result
        rescue => e
          spinner.stop
          raise e
        end
      else
        spinner
      end
    end

    private

    def animate
      while @running
        clear_line
        print build_frame
        sleep(0.1)
        advance_frame
      end
    end

    def build_frame
      spinner_char = get_spinner_char
      message = get_current_message
      elapsed = elapsed_time

      "#{spinner_char} #{message}#{get_dots}#{elapsed}".colorize(:yellow)
    end

    def get_spinner_char
      frames = case @style
               when :dots
                 DOTS_FRAMES
               when :circle
                 CIRCLE_FRAMES
               when :arrow
                 ARROW_FRAMES
               else
                 SPINNER_FRAMES
               end

      frames[@frame_index % frames.length]
    end

    def get_current_message
      if @message
        @message
      else
        # Rotate through thinking messages every 2 seconds
        message_cycle = (elapsed_seconds / 2).to_i
        THINKING_MESSAGES[message_cycle % THINKING_MESSAGES.length]
      end
    end

    def get_dots
      # Add animated dots
      dots_count = (@frame_index / 3) % 4
      "." * dots_count
    end

    def elapsed_time
      return "" unless @start_time

      seconds = elapsed_seconds
      if seconds > 3
        " (#{seconds}s)"
      else
        ""
      end
    end

    def elapsed_seconds
      return 0 unless @start_time
      (Time.now - @start_time).to_i
    end

    def advance_frame
      @frame_index += 1
    end

    def clear_line
      print "\r#{' ' * 80}\r"
    end
  end
end