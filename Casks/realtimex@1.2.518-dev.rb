cask "realtimex@1.2.518-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.518-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "6e0324645c4c92b92fdc99b09d50325e84ac3e6db44ff8fe0660410f62611ff7",
         intel: "d7c764dbe9aa526ea342fa08d8478fb8e5852780274352b61f03c6ea90edf40f"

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
