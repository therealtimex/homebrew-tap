cask "realtimex@1.2.290-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.290-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "1552bab06360396ba2aa6b2c98f2acd32cbb4446c10c9a8623c23e1fdb5430a1",
         intel: "fa6dc07d3d050e324ee4c64eb57ea1d6cf6c4922fae371a5f1c38c8b44b4147e"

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
