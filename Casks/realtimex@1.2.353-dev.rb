cask "realtimex@1.2.353-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.353-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c27312e3dabd452d76e2a58950ad975ff0917276213979fd4aec86672bfcb745",
         intel: "ca529c47ee95643d73b12517ebb25ccb403e8af1a432aa2df31730d0a54da3c6"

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
