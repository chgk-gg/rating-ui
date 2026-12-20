Rails.application.configure do
  config.lograge.enabled = true if Rails.env.production?

  config.lograge.custom_options = lambda do |event|
    headers = event.payload[:headers]
    next {} if headers.nil?

    {
      ip: headers["Fly-Client-IP"],
      user_agent: headers["User-Agent"]&.inspect
    }.compact
  end
end
