cask "realtimex@1.2.511-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.511-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "ad6dd67771bb2dbb60bb9d629b53cb6243fe21e319ab906fc22f2add9b39d3a4",
         intel: "7e3f291ff5cc34bc906e39f334a25b993b2861bf37ba3ace122be598d0ab82e8"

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
