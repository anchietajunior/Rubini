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
        #{"help".colorize(:cyan)}    - Mostra esta mensagem de ajuda
        #{"clear".colorize(:cyan)}   - Limpa a tela
        #{"exit".colorize(:cyan)}    - Sai do chat (você também pode usar 'quit' ou 'bye')

        #{"Como usar:".colorize(:yellow).bold}
        - Digite qualquer pergunta ou comando
        - O Rubini manterá o contexto da conversa
        - Use linguagem natural

      HELP
    end

    def process_message(message)
      print "\n🤔 Pensando...".colorize(:yellow)

      # Add user message to history
      @conversation_history << {role: "user", content: message}

      # Create context-aware prompt
      prompt = build_conversation_prompt

      result = @client.generate_content(prompt)

      # Clear the "thinking" message
      print "\r" + " " * 20 + "\r"

      if result[:success]
        ai_response = result[:content]

        # Add AI response to history
        @conversation_history << {role: "assistant", content: ai_response}

        # Display response
        puts "#{"Rubini:".colorize(:green).bold} #{ai_response}"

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