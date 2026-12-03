cask "quicklookstep" do
  on_arm do
    version "1.6.1"
    sha256 "f3fe4d1f6e5f4c7aa52d637df3a674b5c916a6fa860dd0c00709c890ac3ab2d7"
  end
  on_intel do
    version "1.6"
    sha256 "164e156be8b759ae5212484790e4cd56dd7bdf20257030541a101a6262a64558"
  end

  url "https://github.com/johnboiles/quick-look-step/releases/download/release/v#{version}/QuickLookStep.zip"
  name "QuickLookStep"
  desc "Quick Look previews and Finder thumbnails for CAD models"
  homepage "https://github.com/johnboiles/quick-look-step"

  depends_on macos: :sonoma

  app "QuickLookStep.app"

  preflight_steps do
    run "/bin/sh", args: ["-c", <<~SH]
      case "$(/usr/bin/sw_vers -productVersion)" in
        14|14.[0-5]|14.[0-5].*) echo 'QuickLookStep requires macOS 14.6 or later.' >&2; exit 1 ;;
      esac
    SH
  end

  caveats <<~EOS
    After installing, open QuickLookStep.app once and enable the extensions:
    System Settings → General → Login Items & Extensions → QuickLookStep.
  EOS
end
