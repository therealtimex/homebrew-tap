cask "realtimex@1.2.405-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.405-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "784a25564fe9abb0420a159c2d907d21bb121821f32756c1fc7ab25c877fcb71",
         intel: "faa0a6898661f77be386efd3902c14030b1b4050fad7b9822f7ad9e047b82751"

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
