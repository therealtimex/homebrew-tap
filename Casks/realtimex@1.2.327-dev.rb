cask "realtimex@1.2.327-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.327-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "8b997a4ec3d189e6f92196a97f200c4cb8f9f28a98106542e8afd1e9d39957c0",
         intel: "22916ceba5fd5682584353580b71c74c01fd53daf8f295a8313602befa384b2f"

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
