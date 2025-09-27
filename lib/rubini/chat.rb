require "colorize"

module Rubini
  class Chat
    def initialize(client)
      @client = client
      @conversation_history = []
    end

    def start
      display_welcome

      loop do
        print "\n> ".colorize(:cyan)
        input = gets.chomp.strip

        case input.downcase
        when "exit", "quit", "bye"
          puts "\nObrigado por usar o Rubini! 👋".colorize(:green)
          break
        when "clear"
          system("clear") || system("cls")
          display_welcome
          next
        when "help"
          display_help
          next
        when "format on", "format"
          Rubini::Config.set_format_output(true)
          puts "✅ Formatação de output ativada".colorize(:green)
          next
        when "format off", "raw"
          Rubini::Config.set_format_output(false)
          puts "✅ Formatação de output desativada (modo raw)".colorize(:green)
          next
        when "spinner"
          Rubini::Config.set_spinner_style(:spinner)
          puts "✅ Estilo de loading: spinner clássico".colorize(:green)
          next
        when "spinner dots"
          Rubini::Config.set_spinner_style(:dots)
          puts "✅ Estilo de loading: pontos animados".colorize(:green)
          next
        when "spinner circle"
          Rubini::Config.set_spinner_style(:circle)
          puts "✅ Estilo de loading: círculo giratório".colorize(:green)
          next
        when "spinner arrow"
          Rubini::Config.set_spinner_style(:arrow)
          puts "✅ Estilo de loading: seta rotativa".colorize(:green)
          next
        when ""
          next
        end

        process_message(input)
      end
    end

    private

    def display_welcome
      puts <<~WELCOME
        #{"=" * 50}
        #{"🤖 Bem-vindo ao Rubini".colorize(:blue).bold}
        #{"Seu assistente AI powered by Google Gemini".colorize(:light_blue)}
        #{"=" * 50}

        Digite 'help' para ver os comandos disponíveis
        Digite 'exit' para sair

      WELCOME
    end

    def display_help
      puts <<~HELP

        #{"Comandos disponíveis:".colorize(:yellow).bold}
        #{"help".colorize(:cyan)}         - Mostra esta mensagem de ajuda
        #{"clear".colorize(:cyan)}        - Limpa a tela
        #{"format".colorize(:cyan)}       - Ativa formatação de Markdown (padrão)
        #{"format off".colorize(:cyan)}   - Desativa formatação (modo raw)
        #{"exit".colorize(:cyan)}         - Sai do chat (você também pode usar 'quit' ou 'bye')

        #{"Estilos de loading:".colorize(:yellow).bold}
        #{"spinner".colorize(:cyan)}       - Spinner clássico (padrão)
        #{"spinner dots".colorize(:cyan)}  - Pontos animados
        #{"spinner circle".colorize(:cyan)}- Círculo giratório
        #{"spinner arrow".colorize(:cyan)} - Seta rotativa

        #{"Como usar:".colorize(:yellow).bold}
        - Digite qualquer pergunta ou comando
        - O Rubini manterá o contexto da conversa
        - Use linguagem natural
        - A formatação de Markdown está ativa por padrão
        - Animações interativas durante o processamento

      HELP
    end

    def process_message(message)
      # Add user message to history
      @conversation_history << {role: "user", content: message}

      # Create context-aware prompt
      prompt = build_conversation_prompt

      # Show animated spinner while processing
      result = Rubini::Spinner.show(style: Rubini::Config.spinner_style) do
        @client.generate_content(prompt)
      end

      if result[:success]
        ai_response = result[:content]

        # Add AI response to history
        @conversation_history << {role: "assistant", content: ai_response}

        # Format and display response
        if Rubini::Config.format_output?
          formatted_response = Rubini::Formatter.format_response(ai_response)
          puts "#{"Rubini:".colorize(:green).bold} #{formatted_response}"
        else
          puts "#{"Rubini:".colorize(:green).bold} #{ai_response}"
        end

        # Keep conversation history manageable (last 10 exchanges)
        @conversation_history = @conversation_history.last(20) if @conversation_history.length > 20
      else
        puts "❌ #{"Erro:".colorize(:red).bold} #{result[:error]}"
      end
    end

    def build_conversation_prompt
      if @conversation_history.length <= 1
        return @conversation_history.first[:content]
      end

      # Build context from conversation history
      context = "Histórico da conversa:\n\n"

      @conversation_history[0..-2].each do |exchange|
        role_label = exchange[:role] == "user" ? "Usuário" : "Assistente"
        context += "#{role_label}: #{exchange[:content]}\n\n"
      end

      context += "Usuário: #{@conversation_history.last[:content]}\n\n"
      context += "Responda de forma natural e útil, mantendo o contexto da conversa anterior:"

      context
    end
  end
end