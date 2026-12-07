cask "realtimex@1.2.323-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.323-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "5800120df1cb980ea874f4de14ce0a70c48855669c933352e765d1d29b4de173",
         intel: "6da791401f2434571f5467402667d28f358e26dfdb5d88eb79cc57093671a4dc"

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
