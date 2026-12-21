cask "realtimex@1.2.396-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.396-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "17eb1d2d4e4bfb70ca30fc2600a5abc9a3ddeb1e52b2575ae29f55c60b6ce99d",
         intel: "9cf456a74ef945ba9a9d72805d4e496d21792e075e0a129624415f63417d8176"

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
