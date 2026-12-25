cask "realtimex@1.2.425-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.425-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "dc98843b7005c304c67a9f5acc608e8e088e56b85693f5a3ceceb21189883a24",
         intel: "2ca74ef9436affcf93d43632c28cd2eea3070822dbfc050db1ffcdf7e91c2448"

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
