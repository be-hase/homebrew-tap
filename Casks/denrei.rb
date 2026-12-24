cask "denrei" do
  version "0.2.0,6"
  sha256 "95b86c7b7b3d8c6b09d20ea965e48185317d8237f50344fe0b1f2c7e1659594f"

  url "https://github.com/be-hase/denrei/releases/download/v#{version.csv.first}/denrei-mac-#{version.csv.first}.zip"
  name "denrei for Mac"
  desc "Remote control for Claude Code and Codex sessions from an iPhone"
  homepage "https://denrei.hsbrysk.dev/"

  # The highest build number, with its version, as the cask's version has them.
  livecheck do
    url "https://denrei.hsbrysk.dev/appcast.xml"
    strategy :sparkle do |items|
      item = items.max_by { |i| i.version.to_i }
      "#{item.short_version},#{item.version}"
    end
  end

  # The app updates itself (Sparkle).
  auto_updates true
  # macOS 26 (Tahoe) or later.
  depends_on macos: :tahoe

  app "denrei for Mac.app"

  # Quitting the app stops the daemon it runs.
  uninstall quit: "io.github.be-hase.denrei.mac"

  # denrei's own data, configuration and logs, and the app's preferences and caches. The host
  # keys in the login keychain (the items "denrei host_sign" and "denrei host_box") can't be
  # removed this way: delete them in Keychain Access.
  zap trash: [
    "~/.config/denrei",
    "~/Library/Application Support/denrei",
    "~/Library/Caches/io.github.be-hase.denrei.mac",
    "~/Library/HTTPStorages/io.github.be-hase.denrei.mac",
    "~/Library/Logs/denrei",
    "~/Library/Preferences/io.github.be-hase.denrei.mac.plist",
  ]
end
