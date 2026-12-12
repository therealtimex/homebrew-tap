cask "realtimex@1.2.350-dev" do
  # Define what 'arch' should resolve to for each CPU
  arch arm: "-arm64", intel: ""

  version "1.2.350-dev"

  # Provide both SHA256 hashes
  sha256 arm:   "1d03be88bdf5759394c0559ec1fb0df1842251286406805658f3e0b353311e01",
         intel: "3977cf7a0c45029db010d8cd510aba557fde47663b5df59d232531dfdf27701c"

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
