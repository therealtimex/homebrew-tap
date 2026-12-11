cask "realtimex@1.2.345-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.345-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "c1c3e7218e7224e8b77d060d7f4de648eefda72ae074e6afbfca9a991a4cc628",
         intel: "92ccf2a8a774d816547a148992dc6987ee8688c20275a1cd752994cfd47d203c"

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
