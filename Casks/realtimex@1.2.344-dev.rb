cask "realtimex@1.2.344-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.344-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f422a99f396002a03edf5fa60232b5a3eafd13ff8e173670ca28501b579ce925",
         intel: "9c34012c4bbe2e8ca1302b8f7113bf578e2c4a52f163e5219b18e89fa5ed2a32"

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
