require "net/http"
require "json"

module ChallengeApi
  class Client
    class Error < StandardError; end

    def initialize(base_url: ENV.fetch("CHALLENGE_API_BASE_URL"))
      @base_url = base_url.chomp("/")
    end

    def monthly_comparison(params)
      get("/api/challenge/monthly-comparison", params)
    end

    private

    def get(path, params)
      uri = URI("#{@base_url}#{path}")
      uri.query = URI.encode_www_form(params)

      response = Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https", read_timeout: 10) do |http|
        http.get(uri)
      end

      unless response.is_a?(Net::HTTPSuccess)
        raise Error, "Challenge API returned #{response.code}"
      end

      JSON.parse(response.body)
    rescue JSON::ParserError, Timeout::Error, Errno::ECONNREFUSED, SocketError => e
      raise Error, e.message
    end
  end
end
