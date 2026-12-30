cask "realtimex@1.2.468-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.468-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "d32e48232dc7df6b49ef0385346a9b350857f562abee819b8c2a3ae7faa8ce53",
         intel: "bb4e8a17335c660cb2578a03527b94fa7e7858d7e4e617b01347b7ec88fff4bb"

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
