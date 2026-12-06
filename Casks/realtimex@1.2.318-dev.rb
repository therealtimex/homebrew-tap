cask "realtimex@1.2.318-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.318-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "58296daaa3a13b1c574e4414f222c3bb6fd346e6fd07a8b57503dc8e49bbee2b",
         intel: "a9387d00630ccbb316bdcd9eb00dda9f79536a544c6182c0312774647c41ff8a"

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
