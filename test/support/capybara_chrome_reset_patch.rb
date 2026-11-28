# Workaround for https://github.com/teamcapybara/capybara/issues/2865
if Gem.loaded_specs.fetch("capybara").version > Gem::Version.new("3.40.0")
  raise "Capybara #{Gem.loaded_specs.fetch("capybara").version} may include a fix for teamcapybara/capybara#2865: " \
    "check, then remove #{__FILE__} and its require in test/test_helper.rb"
end

module CapybaraChromeResetPatch
  private

  # Replace the wildcard call with a cookie wipe plus a per-origin clear for the app server.
  def execute_cdp(cmd, params = {})
    return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    types = params[:storageTypes].to_s.split(",")
    super("Network.clearBrowserCookies") if types.delete("cookies")

    origin = Capybara.current_session.server&.base_url
    super(cmd, params.merge(origin: origin, storageTypes: types.join(","))) if origin && types.any?
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(CapybaraChromeResetPatch)
