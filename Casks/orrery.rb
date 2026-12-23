cask "orrery" do
  version "0.1.0"
  sha256 "0e6d4b489b77a6c48c9bcdda3f4e2878ab05c9735e0678332505c43188489f57"

  url "https://github.com/aleksey925/orrery/releases/download/v#{version}/orrery_#{version}_darwin_universal.zip"
  name "Orrery"
  desc "Light IDE for APIs and databases"
  homepage "https://github.com/aleksey925/orrery"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Orrery.app"
  binary "#{appdir}/Orrery.app/Contents/Resources/bin/orrery"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Orrery.app"]
  end

  zap trash: [
    "~/.config/orrery",
    "~/Library/Caches/io.github.aleksey925.orrery",
    "~/Library/HTTPStorages/io.github.aleksey925.orrery",
    "~/Library/Saved Application State/io.github.aleksey925.orrery.savedState",
    "~/Library/WebKit/io.github.aleksey925.orrery",
  ]
end
