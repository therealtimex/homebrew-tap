cask "realtimex@1.2.400-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.400-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "4aa91de7da0f3efc765c668e9af17d96e2c6e2c2618a204774d49e87e76eb714",
         intel: "2acb6ad4bef48211be541eeef2ea2b6dbc69b2cb4f18e487c29940765119ea18"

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
