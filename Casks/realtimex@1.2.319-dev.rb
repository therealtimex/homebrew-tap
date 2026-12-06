cask "realtimex@1.2.319-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.319-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "1433d3323be4f32a70d4782695e1c63472e50aa5c437687dd23de417c914888e",
         intel: "27fa80a884f2c6710ec463266ba97854f6c8ba2cdc04e596dd07f443308b8d6d"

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
