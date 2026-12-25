cask "realtimex@1.2.427-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.427-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "d6ef63a03b303092514d7cb5bbf715ab0e2f2b5f6a325e7f7dc69877333ee8d7",
         intel: "13ac5670f13fd13206e0d8995f0610b5fb7811968e92d6f40ae3199fb969dd49"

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
