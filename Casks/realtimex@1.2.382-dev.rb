cask "realtimex@1.2.382-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.382-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "8f2e6941b34fc77cf4dff68818289bac4b10c6d471406d6e23c997006585fba2",
         intel: "fd065967b0f05ced9d12db417d0241541b24cb224245cc1d2425b4bc7dde3a9f"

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
