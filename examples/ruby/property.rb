# LaEncontre Property API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby property.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/laencontre/property")
uri.query = URI.encode_www_form('query' => 'https://www.laencontre.com.pe/inmueble/64ef-ab3e-1a1ad10-56bb4fe8e7c3-755f')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
