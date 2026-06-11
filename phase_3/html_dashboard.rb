require_relative 'handler'

class HtmlDashboard < Handler
  def initialize(output_file = 'dashboard.html')
    @output_file = output_file
    @events = []
  end

  def handle(event)
    @events << event
    generate_html
  end

  private

  def generate_html
    File.write(@output_file, <<~HTML)
      <!DOCTYPE html>
      <html lang="en">
      <head>
        <meta charset="UTF-8">
        <title>LifeTrack Dashboard</title>
        <style>
          * { margin: 0; padding: 0; box-sizing: border-box; }
          body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; max-width: 900px; margin: 0 auto; padding: 2rem; background: #f0f2f5; color: #333; }
          h1 { font-size: 1.8rem; margin-bottom: 0.25rem; color: #1a1a2e; }
          .subtitle { color: #666; margin-bottom: 1.5rem; font-size: 0.9rem; }
          table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
          th { background: #1a1a2e; color: white; padding: 0.75rem 1rem; text-align: left; font-weight: 600; font-size: 0.85rem; text-transform: uppercase; letter-spacing: 0.05em; }
          td { padding: 0.75rem 1rem; border-bottom: 1px solid #eee; }
          tr:last-child td { border-bottom: none; }
          .Work { border-left: 4px solid #e67e22; }
          .Study { border-left: 4px solid #2ecc71; }
          .Exercise { border-left: 4px solid #e74c3c; }
          .Meal { border-left: 4px solid #9b59b6; }
          .badge { display: inline-block; padding: 0.15rem 0.5rem; border-radius: 4px; font-size: 0.8rem; font-weight: 600; color: white; }
          .badge-work { background: #e67e22; }
          .badge-study { background: #2ecc71; }
          .badge-exercise { background: #e74c3c; }
          .badge-meal { background: #9b59b6; }
          .count { font-weight: 600; color: #1a1a2e; }
        </style>
      </head>
      <body>
        <h1>LifeTrack Dashboard</h1>
        <p class="subtitle">#{@events.length} event(s) logged</p>
        <table>
          <thead>
            <tr><th>Time</th><th>Type</th><th>Description</th><th>Duration</th></tr>
          </thead>
          <tbody>
            #{@events.reverse.map { |e| event_row(e) }.join("\n            ")}
          </tbody>
        </table>
      </body>
      </html>
    HTML
  end

  def event_row(event)
    type = event.type
    "<tr class=\"#{type}\">" \
      "<td>#{event.timestamp.strftime('%Y-%m-%d %H:%M')}</td>" \
      "<td><span class=\"badge badge-#{type.downcase}\">#{type}</span></td>" \
      "<td>#{escape_html(event.description)}</td>" \
      "<td>#{event.duration} min</td>" \
    "</tr>"
  end

  def escape_html(text)
    text.to_s.gsub('&', '&amp;').gsub('<', '&lt;').gsub('>', '&gt;').gsub('"', '&quot;')
  end
end
