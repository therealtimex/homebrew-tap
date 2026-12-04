cask "realtimex@1.2.312-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.312-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "82503f2f1b1564e5806f5d61561d0d0cdc0e01a3c9b10aec2bf8ea26c2469e4a",
         intel: "407fa3f41a870cc477e57a777492b07c5f2f6233b5910397dca1fdf30747d8a9"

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
