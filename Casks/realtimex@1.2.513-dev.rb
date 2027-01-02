cask "realtimex@1.2.513-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.513-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "0db922aba7d3a567c5f5c6db5ca1a06f8772364b0395667ab82989c406b1c077",
         intel: "66c23b7f4da57c1fa5f935d884f9fa1bab1d33f694163a1781cbe7ab42cf088e"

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
