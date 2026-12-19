cask "realtimex@1.2.391-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.391-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "3d3e2099731c18b5a5ed10b98a39587e4c3ec89f493da803ed5a7de8c636ae8a",
         intel: "d277f09d2bad7317d1ff7877eea02a21e8ea3eeb37f47e13a4d60386710b2fbf"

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
