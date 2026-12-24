cask "realtimex@1.2.422-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.422-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "bf1dffafebd661b581a591633ff7c0f46db0a4da3412ac5cd1307618bc044e65",
         intel: "3623a8f90fd7ad09f49f2cf94c18beda52c18b78ade45ca84920c872dcbaf0e3"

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
