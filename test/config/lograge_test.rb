require "test_helper"

class LogrageTest < ActiveSupport::TestCase
  def custom_options(headers)
    event = ActiveSupport::Notifications::Event.new("process_action.action_controller", nil, nil, "id", {headers:})
    Rails.application.config.lograge.custom_options.call(event)
  end

  test "logs client IP and quoted user agent" do
    options = custom_options({"Fly-Client-IP" => "203.0.113.7", "User-Agent" => 'Some "Bot" 1.0'})

    assert_equal({ip: "203.0.113.7", user_agent: '"Some \"Bot\" 1.0"'}, options)
  end

  test "omits missing headers" do
    assert_empty custom_options({})
  end
end
