cask "realtimex@1.2.481-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.481-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "4c444611b26ab968763a81bf1f34abb4724b9e02cb9e518b43ca49c40a139117",
         intel: "b50e71710c79b4c0633e2c8a03752e27419430cec529241afd1351d4ce02b479"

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
