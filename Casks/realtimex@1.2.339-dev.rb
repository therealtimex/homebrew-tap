cask "realtimex@1.2.339-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.339-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "fde28fe2ed9d9396a6798806663bd8a5370d1346e6ad8f1c707f04e17bb9adce",
         intel: "e0faee432b176f0189005ff9d1ce928580b01e8302e1a980fe68d547d895f268"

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
