cask "realtimex@1.2.432-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.432-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "1283402d67f2418eba9ced3610d0ca12ab0e158c729c639f71bab11c62955313",
         intel: "05486d72591363cb79b7eff033c6f3897c5164cb344de092355b861472d88353"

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
