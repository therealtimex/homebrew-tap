cask "realtimex@1.2.441-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.441-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "46356273210ec42838b3650c6f24275c5c5b8974c00b65ee0599ae3d54a0596a",
         intel: "07a670dcd076ca1d116d9fb8e750f2d97224a2ab6568cbe74e0a5eba6498fabb"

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
