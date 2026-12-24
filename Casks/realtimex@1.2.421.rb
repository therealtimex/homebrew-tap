cask "realtimex@1.2.421" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.421"

  # Provide both SHA256 hashes
  sha256 arm:   "95e137a7496c6fc8cd87c79e3bfcfa1c4c14e1f4b6a5d3093d1eb047f0aebd30",
         intel: "fc7875c16b6cb30ebc6ebaede93868c6f3c222cf05f390e913027a233b27d55d"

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
