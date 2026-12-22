cask "realtimex@1.2.404-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.404-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "bf0ad0588045bdbf1d543e0817b4c5d223755a835f4c7c2c9ac1f3d0d37428cd",
         intel: "55054e6896079464a04d38c3c767fba38b05dc813cba037f225d8268c4b7c084"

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
