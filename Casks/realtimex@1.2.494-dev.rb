cask "realtimex@1.2.494-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.494-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "0e1b8f76a2ac6669e22cc9b44077e3d56b1b615e786b00073cca7c6382cd31ce",
         intel: "92ec603b9bf22eb078b3ee46a36cc4ab8c9f2fa4ba77237d4a8ccdc833a544e6"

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
