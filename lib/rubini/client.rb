require "faraday"
require "json"

module Rubini
  class Client
    API_BASE_URL = "https://generativelanguage.googleapis.com/v1beta"

    def initialize(api_key)
      @api_key = api_key
      @connection = Faraday.new(url: API_BASE_URL) do |f|
        f.request :json
        f.response :json
        f.adapter Faraday.default_adapter
      end
    end

    def generate_content(prompt, model: "gemini-2.5-flash")
      response = @connection.post("models/#{model}:generateContent") do |req|
        req.params["key"] = @api_key
        req.body = {
          contents: [
            {
              parts: [
                {
                  text: prompt
                }
              ]
            }
          ],
          generationConfig: {
            temperature: 0.7,
            topK: 40,
            topP: 0.95,
            maxOutputTokens: 8192
          }
        }
      end

      handle_response(response)
    end

    def list_models
      response = @connection.get("models") do |req|
        req.params["key"] = @api_key
      end

      case response.status
      when 200
        models = response.body.dig("models") || []
        {success: true, models: models}
      else
        {success: false, error: "HTTP #{response.status}: #{response.body}"}
      end
    end

    private

    def handle_response(response)
      case response.status
      when 200
        candidates = response.body.dig("candidates")
        if candidates&.any?
          content = candidates.first.dig("content", "parts", 0, "text")
          {success: true, content: content}
        else
          {success: false, error: "No content generated"}
        end
      when 400
        error_message = response.body.dig("error", "message") || "Bad request"
        {success: false, error: "API Error: #{error_message}"}
      when 403
        {success: false, error: "Invalid API key or insufficient permissions"}
      when 404
        error_message = response.body.dig("error", "message") || "Model not found"
        {success: false, error: "Model Error: #{error_message}"}
      when 429
        {success: false, error: "Rate limit exceeded. Please try again later."}
      when 500..599
        {success: false, error: "Server error (#{response.status}). Please try again later."}
      else
        {success: false, error: "HTTP #{response.status}: #{response.body}"}
      end
    end
  end
end