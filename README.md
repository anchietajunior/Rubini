# Rubini 🤖

Rubini é um agente de IA para linha de comando que utiliza a API do Google Gemini para fornecer um chat interativo diretamente no seu terminal.

## Características

- 🚀 Chat interativo com Google Gemini
- 🎨 Interface colorida e amigável
- 💾 Manutenção do contexto da conversa
- ⚙️ Configuração simples de API key
- 🔒 Suporte a variáveis de ambiente para segurança

## Instalação

### Instalação local (desenvolvimento)

```bash
git clone https://github.com/yourusername/rubini.git
cd rubini
bundle install
bundle exec rake install
```

### Instalação via RubyGems (quando disponível)

```bash
gem install rubini
```

Ou adicione ao seu Gemfile:

```ruby
gem 'rubini'
```

## Configuração

### 1. Obtenha uma API Key do Google Gemini

1. Acesse [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Crie uma nova API key
3. Copie a chave gerada

### 2. Configure a API Key

**Opção 1: Usando o comando de configuração**
```bash
rubini --setup
```

**Opção 2: Usando variável de ambiente**
```bash
export GEMINI_API_KEY=sua_api_key_aqui
```

**Opção 3: Arquivo de configuração**
A API key é salva automaticamente em `~/.rubini/config.json` quando você usa o comando `--setup`.

## Uso

### Iniciar o chat

```bash
rubini
```

### Comandos disponíveis

- `rubini` - Inicia o chat interativo
- `rubini --help` - Mostra a ajuda
- `rubini --version` - Mostra a versão
- `rubini --setup` - Configura a API key

### Comandos do chat

Durante o chat, você pode usar:

- `help` - Mostra os comandos disponíveis
- `clear` - Limpa a tela
- `exit`, `quit`, `bye` - Sai do chat

### Exemplo de uso

```bash
$ rubini
==================================================
🤖 Bem-vindo ao Rubini
Seu assistente AI powered by Google Gemini
==================================================

Digite 'help' para ver os comandos disponíveis
Digite 'exit' para sair

> Olá! Como você pode me ajudar?

Rubini: Olá! Eu sou o Rubini, seu assistente de IA. Posso ajudar você com uma grande variedade de tarefas...

> Explique como funciona machine learning

Rubini: Machine Learning é uma subárea da inteligência artificial...
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake test` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/rubini. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/[USERNAME]/rubini/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the Rubini project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/[USERNAME]/rubini/blob/main/CODE_OF_CONDUCT.md).
