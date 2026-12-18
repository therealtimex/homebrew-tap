cask "realtimex@1.2.390-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.390-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "438d9bd02648561ad5b7cd0e12a21fa694354b6ce3f05ed6bf86d962e7971606",
         intel: "f43b20a704c0c2302226555c97ba999c02f12c97e04bea552c635aed032f8412"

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
