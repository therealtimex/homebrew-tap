cask "realtimex@1.2.414-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.414-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "5f3d838d55e4d019cb4e2d040483a29c88462bc954995f91e679e4af8946dbda",
         intel: "74767be5deb6d74d4977981d51b0d7e94526a1f6a86461b31ce25bb7e833a874"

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
