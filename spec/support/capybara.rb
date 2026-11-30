# frozen_string_literal: true

require 'capybara/rspec'

Capybara.register_driver :headless_chrome do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  %w[headless=new no-sandbox disable-gpu disable-dev-shm-usage window-size=1400,1400].each do |arg|
    options.add_argument("--#{arg}")
  end

  Capybara::Selenium::Driver.new(app, browser: :chrome, capabilities: [options])
end

Capybara.javascript_driver = :headless_chrome
