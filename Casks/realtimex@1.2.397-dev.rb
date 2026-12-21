cask "realtimex@1.2.397-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.397-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "1044b0d2314fe834978b055636643dbf08c62311ed887a4f2ac26c421500eeb4",
         intel: "5eda4e9257b10751cae4a06f1fdc165c79c6d2841a0f673ad76314aa6b93e9cc"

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
