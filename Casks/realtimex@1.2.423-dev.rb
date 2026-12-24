cask "realtimex@1.2.423-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.423-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "6b9a73007db82904c4db15c4fb4df1007ebc9ed008b0792807599ced0b96363d",
         intel: "c3678dfc677c281a682db7ae8df895fb1ecaf53e3cba086eeec28c339289ac1c"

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
