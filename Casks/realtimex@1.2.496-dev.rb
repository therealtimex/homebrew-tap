cask "realtimex@1.2.496-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.496-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "850014481f636ebc6a36452f8200e016c5577448682b4bfc206e8b3554648988",
         intel: "e73245f471d9602481fa2fea58209dc4c5dfd60272955aa2bc3f39833f2e35f3"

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
