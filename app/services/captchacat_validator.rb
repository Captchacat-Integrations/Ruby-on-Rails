require "net/http"
require "json"
require "uri"

class CaptchacatValidator
  CAPTCHACAT_API_KEY = "" # Your API key

  def self.validate(token)
    return { valid: false, message: "Token is missing" } if token.nil? || token.empty?

    uri = URI.parse("https://challenge.captchacat.com/validate_token")
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    http.open_timeout = 10
    http.read_timeout = 10

    request = Net::HTTP::Post.new(uri.path)
    request["Content-Type"] = "application/json"
    request.body = { api_key: CAPTCHACAT_API_KEY, token: token }.to_json

    response = http.request(request)

    if response.code.to_i >= 200 && response.code.to_i < 300
      { valid: true }
    else
      { valid: false, message: "Server error: #{response.code}" }
    end
  rescue StandardError => e
    { valid: false, message: e.message }
  end
end
