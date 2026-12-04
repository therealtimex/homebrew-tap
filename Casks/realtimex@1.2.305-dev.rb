cask "realtimex@1.2.305-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.305-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "eb7bc3a7c1194915dff00c3eb0da2b89707b312669bc7fb262be638d121cf236",
         intel: "089d5cc11f3ba0e3c07740ff3517b1e55853ca8bbf86723d22995b73df07239f"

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
