cask "realtimex@1.2.317-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.317-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "099e3980d202aa894c5af8f15aa9f08591499fb74a1103e9343f0176bc96405f",
         intel: "8f06985ef6248875bbb794a39df9c5d494479b5763ecdc569745eeb0d7b49542"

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
