cask "realtimex@1.2.398-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.398-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "86cf16bbf77dfb208869ed34851ffe09b78e19f7ab6bbbe3ba490494319dc355",
         intel: "72fe0b4f85c8d5b241cf6e2c353dbf9d212129d136050e907eefa6d792ce901f"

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
