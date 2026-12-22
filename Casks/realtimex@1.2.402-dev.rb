cask "realtimex@1.2.402-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.402-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "a052fcf3bc36647bbb1c61e14fae1043ff61dff9d7f93b893e52e55f9908f150",
         intel: "3bb3491a8e9141a47e30102c46635783abbf4392452604f0e32f0f440c7b3365"

  # Use the #{arch} variable in your URL
  url "https://github.com/therealtimex/realtimex/releases/download/v#{version}/RealTimeX.AI-#{version}#{arch}.dmg"

  name "RealTimeX"
  desc "Find powerful AI Agents for RealTimeX"
  homepage "https://realtimex.ai/"

  app "RealTimeX.AI.app"

  preflight do
    system_command "/usr/bin/osascript",
                   args: ["-e", 'tell application "RealTimeX.AI" to quit']
  end

  caveats <<~EOS
    RealTimeX.AI will be placed in Applications.
  EOS
end
