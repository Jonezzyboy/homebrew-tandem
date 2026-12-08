# Not "tandem": homebrew-cask's tandem is an unrelated app, and an unqualified
# `brew install --cask tandem` resolves to it.
cask "tandem-repos" do
  version "0.41.0"
  sha256 "8e8d5b7e95bf3747f89cafb1d2b827cbbb1a599ef4d1db85697b92d9fb9b9c94"

  url "https://github.com/Jonezzyboy/tandem/releases/download/v#{version}/Tandem_v#{version}_macos_universal.zip"
  name "Tandem"
  desc "Worktrees, merge order and linked PRs for one change across many repos"
  homepage "https://github.com/Jonezzyboy/tandem"

  depends_on formula: "gh"
  depends_on :macos

  app "Tandem.app"
  # homebrew-core's td (a to-do list) installs the same command; brew refuses to
  # link over it, and casks can no longer declare a conflict with a formula.
  binary "#{appdir}/Tandem.app/Contents/MacOS/td"

  # Ad-hoc signed rather than notarised, so Gatekeeper blocks first launch
  # otherwise. Drop once the build carries a Developer ID signature.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Tandem.app"],
        writable_paths: ["Tandem.app"],
        writable_base:  :appdir
  end

  # Changes and worktrees under ~/code/.tandem are the user's work, so zap
  # leaves them alone.
  zap trash: [
    "~/Library/Application Support/com.alanjones.tandem",
    "~/Library/Caches/com.alanjones.tandem",
    "~/Library/HTTPStorages/com.alanjones.tandem",
    "~/Library/Saved Application State/com.alanjones.tandem.savedState",
    "~/Library/WebKit/com.alanjones.tandem",
  ]
end
