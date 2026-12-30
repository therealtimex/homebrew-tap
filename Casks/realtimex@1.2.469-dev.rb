cask "realtimex@1.2.469-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.469-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "85c87569085941736b404da3d11074316f768c25fdae16037228c5f8eb1ab16d",
         intel: "2467b5bb15422c05c11328fa98eda67de982213cc8903db682477bdf0b07776b"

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
