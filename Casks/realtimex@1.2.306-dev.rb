cask "realtimex@1.2.306-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.306-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "1db6b150ffc273b8dafaa88967ac2aa2f0f8a8c75d31bb41d05d6e51750f1099",
         intel: "bdb9cb43ccec83b46270415f354830bcc2829f082700085885f1cea9087509ac"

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
