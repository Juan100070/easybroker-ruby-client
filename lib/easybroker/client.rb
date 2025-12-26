require 'net/http'
require 'json'
require 'uri'

module EasyBroker
  class Client
    BASE_URL = 'https://api.stagingeb.com'.freeze

    def initialize(api_key)
      @api_key = api_key
    end

    def get(path, params = {})
      uri = URI.join(BASE_URL, path)
      uri.query = URI.encode_www_form(params) if params.any?

      request = Net::HTTP::Get.new(uri)
      request['X-Authorization'] = @api_key
      request['Accept'] = 'application/json'

      response = Net::HTTP.start(uri.host, uri.port, use_ssl: true) do |http|
        http.request(request)
      end

      raise "Error HTTP #{response.code}" unless response.is_a?(Net::HTTPSuccess)

      JSON.parse(response.body)
    end
  end
end
