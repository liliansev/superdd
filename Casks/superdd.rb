cask "superdd" do
  version "0.2.0"
  sha256 "5fd1fc9485e60f0fae3003d3e4662c113f2762fc8902a239fc1eeba6e038d9b1"

  url "https://github.com/liliansev/superdd/releases/download/v#{version}/SuperDD.dmg"
  name "SuperDD"
  desc "Sorts new files into the folders or cloud drives you choose"
  homepage "https://github.com/liliansev/superdd"

  depends_on macos: :tahoe

  app "SuperDD.app"

  uninstall quit: "io.github.liliansev.superdd"

  zap trash: [
    "~/Library/Application Support/SuperDD",
    "~/Library/Preferences/io.github.liliansev.superdd.plist",
  ]

  caveats <<~EOS
    SuperDD is not notarized by Apple, so macOS blocks its first launch.
    Open it once, then go to System Settings > Privacy & Security
    and click "Open Anyway".

    It works in full for 7 days. "Activate SuperDD" in the app then
    opens the site where you choose your price, 0 EUR included.
  EOS
end
