cask "i-see-logic-pro" do
  version "1.4.0"
  sha256 "2865b97154cc2f90196805d0e06be5ab9011179878aa582dc511736e30cc6aba"

  url "https://github.com/karlingen/i-see-logic-pro/releases/download/v#{version}/ISeeLogicPro-#{version}.zip"
  name "I See Logic Pro"
  desc "Light theme and Classic mode for Logic Pro 13"
  homepage "https://github.com/karlingen/i-see-logic-pro"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "I See Logic Pro.app"

  # Apple did not notarize the app. Without this step, macOS blocks the app at the first start.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "I See Logic Pro.app"], chdir: "{{appdir}}"
  end

  zap trash: [
    "~/Library/Caches/io.github.karlingen.i-see-logic-pro",
    "~/Library/Preferences/io.github.karlingen.i-see-logic-pro.plist",
  ]
end
