cask "realtimex@1.2.467-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.467-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "5f5bb16dd024a83362b0bcbcc35e6978e0e58c067b31896bb1ce8a105f7e29eb",
         intel: "c48da8ed783ecfb300a000d93776e66646390625e341379c890c25acf6a7ec92"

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
