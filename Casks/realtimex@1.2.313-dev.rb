cask "realtimex@1.2.313-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.313-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "51298591158cbcc7ccf63d2517166d51eb5bd8205c64bf6077cc1be00478b8ea",
         intel: "80596f024f8d50513ea601ac4be5bb38f60bcf0c28e9c387ba2b6080cbac9714"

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
