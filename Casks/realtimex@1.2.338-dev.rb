cask "realtimex@1.2.338-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.338-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "f7f936661e74a6d39b770041fdcbd9f796c7883f216ef1d1dda98e1c8865edd7",
         intel: "a1f3bd30122ac4ff2ddc342af4eff94cd8dd2c454279e44a7aea041aeca6297a"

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
