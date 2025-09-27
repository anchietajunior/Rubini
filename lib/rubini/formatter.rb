require "colorize"

module Rubini
  class Formatter
    def self.format_response(text)
      new.format(text)
    end

    def format(text)
      # Remove leading/trailing whitespace
      text = text.strip

      # Convert markdown to terminal-friendly format
      formatted = text.dup

      # Convert headers
      formatted = convert_headers(formatted)

      # Convert code blocks
      formatted = convert_code_blocks(formatted)

      # Convert inline code
      formatted = convert_inline_code(formatted)

      # Convert bold text
      formatted = convert_bold(formatted)

      # Convert lists
      formatted = convert_lists(formatted)

      # Clean up extra newlines
      formatted = clean_newlines(formatted)

      formatted
    end

    private

    def convert_headers(text)
      text.gsub(/^### (.+)$/, "\n#{"\\1".colorize(:yellow).bold}")
        .gsub(/^## (.+)$/, "\n#{"\\1".colorize(:cyan).bold}")
        .gsub(/^# (.+)$/, "\n#{"\\1".colorize(:blue).bold}")
    end

    def convert_code_blocks(text)
      # Replace code blocks with well-formatted, readable code
      text.gsub(/```(\w+)?\n(.*?)\n```/m) do |match|
        language = $1
        code = $2

        # Format each line with better readability
        formatted_code = code.split("\n").map do |line|
          # Use white text on dark background for better contrast
          "  #{line}".colorize(:white)
        end.join("\n")

        # Create header with language info
        header = if language
                   "\n┌─ #{language.upcase} ─┐".colorize(:green).bold
                 else
                   "\n┌─ CÓDIGO ─┐".colorize(:green).bold
                 end

        # Create footer for visual separation
        header_length = remove_ansi_codes(header).length - 1 # Remove newline
        footer_width = [header_length - 2, 10].max # Minimum width of 10
        footer = "└" + "─" * footer_width + "┘".colorize(:green).bold

        # Add proper spacing: empty line before, header, code, footer, empty line after
        "\n#{header}\n#{formatted_code}\n#{footer}\n"
      end
    end

    def convert_inline_code(text)
      # Use bright cyan with background for better visibility
      text.gsub(/`([^`]+)`/, " #{" \\1 ".colorize(:black).on_light_cyan} ")
    end

    def convert_bold(text)
      text.gsub(/\*\*([^*]+)\*\*/, "\\1".colorize(:bold))
    end

    def convert_lists(text)
      # Convert bullet points
      text.gsub(/^\*\s+(.+)$/, "• \\1".colorize(:light_blue))
        .gsub(/^\-\s+(.+)$/, "• \\1".colorize(:light_blue))
        .gsub(/^\+\s+(.+)$/, "• \\1".colorize(:light_blue))
        # Convert numbered lists
        .gsub(/^\d+\.\s+(.+)$/, "#{" ▸ ".colorize(:yellow)}\\1")
    end

    def clean_newlines(text)
      # Remove excessive newlines but keep paragraph breaks
      text.gsub(/\n{3,}/, "\n\n")
        .gsub(/^\n+/, "")
        .gsub(/\n+$/, "")
    end

    def remove_ansi_codes(text)
      # Remove ANSI escape sequences (color codes)
      text.gsub(/\e\[[0-9;]*m/, "")
    end
  end
end