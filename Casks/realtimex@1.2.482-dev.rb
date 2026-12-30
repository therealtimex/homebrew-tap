cask "realtimex@1.2.482-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.482-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "2275d437985af7cc5a36d2afa21b9b5fec498708df4576a8c0d891d81641142e",
         intel: "84511a9c92c99a4a4ec5f92bc12e2e7defa6af458a9fe31140473b2f76fa52be"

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
