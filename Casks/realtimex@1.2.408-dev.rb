cask "realtimex@1.2.408-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.408-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "041cf753cef43ce899b6258bdc7947df11709a11ba6f2502639570c935bea4a2",
         intel: "82341a711907531cb1d8696e80ee7cd5a87944cd00e4c4259c0c66e22f45dfc1"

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
