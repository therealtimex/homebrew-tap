cask "realtimex@1.2.463-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.463-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "5089fb59b0ddc6d9591401e8a48e9399e92ed7db957604ecc1bb923852202c10",
         intel: "8d394f38fc5a8af3c61c66c9514859cf5a2205369ecf77a8c646c02a87f5ef7c"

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
