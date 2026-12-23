cask "realtimex@1.2.416-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.416-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "bfdac48c1ef67189e6ff5b5c20fe5379fe15516b5d5ad59f9fb4e73bb908795c",
         intel: "a7a51d38a84e4de415ec7a779d4fa4b872818ab1abcd3922e86b1b81c14272cf"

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
