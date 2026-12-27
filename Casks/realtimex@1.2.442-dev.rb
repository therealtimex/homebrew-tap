cask "realtimex@1.2.442-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.442-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "1daf065474d74e51b5e87bce07178f0132a23b222d5a2fff0df498ae1779160e",
         intel: "a02f56f38f0fbf0d37a54d96d358e740b01baa9342dc197b6f52b3c8c7fa5a09"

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
