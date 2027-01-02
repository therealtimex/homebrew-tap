cask "realtimex@1.2.517-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.517-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f3c6951956910e4e4585d485d91b5eebbe16d9fb8a53b44811a533ece8843a0a",
         intel: "5e6cf3fdcb5e3c5c331dad3c228e8634fe2c3e681abfdef8d8a1908cc150585f"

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
