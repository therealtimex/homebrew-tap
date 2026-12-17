cask "realtimex@1.2.384-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.384-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "050d917af3b0ae4d77169f72f679b045f326094656b790b0a51f88a6e46933e9",
         intel: "69d39917d3cc2f982a424c8ae7f3995055ef006eeac5ae27e084ea1c59e53041"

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
