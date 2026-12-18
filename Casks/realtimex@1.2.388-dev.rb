cask "realtimex@1.2.388-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.388-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f21408906e1f9cad7fd7c48d5f861414a8f29127845386e2bccd259cc3cb891d",
         intel: "961f370a91133326b1ff17dadfdaeab846da2b293c1dcdf9cad598c2df4dbad7"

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
