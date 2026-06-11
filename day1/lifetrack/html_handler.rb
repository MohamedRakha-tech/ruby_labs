require_relative 'handler'

class HtmlHandler < Handler
  DASHBOARD_FILE = 'dashboard.html'

  def initialize
    @events = []
  end

  def handle(event)
    @events << event
    generate_html
  end

  private

  def generate_html
    File.write(DASHBOARD_FILE, build_page)
  end

  def build_page
    total_time = @events.sum(&:duration_minutes)
    breakdown = @events.group_by(&:type).transform_values(&:count)

    <<~HTML
      <!DOCTYPE html>
      <html>
      <head><meta charset="UTF-8"><title>LifeTrack Dashboard</title>
      <style>
        body { font-family: -apple-system, sans-serif; max-width: 800px; margin: 2em auto; padding: 0 1em; }
        h1 { border-bottom: 2px solid #333; padding-bottom: 0.3em; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        th { background: #f0f0f0; }
        tr:nth-child(even) { background: #fafafa; }
        .stats { display: flex; gap: 1em; margin-bottom: 2em; flex-wrap: wrap; }
        .stat { background: #f5f5f5; padding: 1em 1.5em; border-radius: 6px; text-align: center; flex: 1; min-width: 120px; }
        .stat-value { font-size: 2em; font-weight: bold; }
        .stat-label { color: #555; margin-top: 0.3em; }
        .footer { margin-top: 2em; color: #888; font-size: 0.85em; }
      </style></head>
      <body>
        <h1>LifeTrack Dashboard</h1>
        <div class="stats">
          <div class="stat"><div class="stat-value">#{@events.size}</div><div class="stat-label">Total Events</div></div>
          <div class="stat"><div class="stat-value">#{total_time}</div><div class="stat-label">Total Minutes</div></div>
          #{breakdown.map { |type, count| "<div class=\"stat\"><div class=\"stat-value\">#{count}</div><div class=\"stat-label\">#{type.to_s.capitalize}</div></div>" }.join("\n          ")}
        </div>
        <table>
          <tr><th>Time</th><th>Type</th><th>Description</th><th>Duration</th></tr>
          #{@events.map { |e| "<tr><td>#{e.timestamp.strftime('%Y-%m-%d %H:%M')}</td><td>#{e.type.to_s.capitalize}</td><td>#{e.description}</td><td>#{e.duration_minutes} min</td></tr>" }.join("\n          ")}
        </table>
        <div class="footer">Generated at #{Time.now.strftime('%Y-%m-%d %H:%M')}</div>
      </body>
      </html>
    HTML
  end
end
