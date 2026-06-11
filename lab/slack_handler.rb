require_relative 'handler'
require 'net/http'
require 'uri'
require 'json'

class SlackHandler < Handler
  def initialize(webhook_url: nil)
    @webhook_url = webhook_url || ENV['SLACK_WEBHOOK_URL']
  end

  def handle(event)
    return warn "SlackHandler: no webhook URL set" unless @webhook_url

    payload = {
      text: "[#{event.timestamp.strftime('%Y-%m-%d %H:%M')}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
    }

    uri = URI.parse(@webhook_url)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    request = Net::HTTP::Post.new(uri.path, { 'Content-Type' => 'application/json' })
    request.body = payload.to_json
    http.request(request)
  end
end
