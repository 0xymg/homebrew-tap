cask "notepadrr" do
  arch arm: "arm64", intel: "x86_64"
  os linux: "linux-"

  version "1.0.0,85"
  sha256 arm:          "ea36179d2ff5abf5eee56fc48f08cc58f9a109d8ff0bf0366a219b49fa55672a",
         intel:        "035ea8c1013b77c5ea72a34c861ba20e165fde51e0644e9ebfd96432e4b687ac",
         arm64_linux:  "910f1ee405856f9d40f1b9a03347ac838ccb4a1d5f2117359394c93e0fb97a27",
         x86_64_linux: "6afc9d6e72084a9eecb5cf6ffacf4b4fc2116908efcc512ad5983cf77d38b4c1"

  file = "NotepadRR-#{version.csv.first}-#{version.csv.second}-#{os}#{arch}"
  file += on_system_conditional(macos: "-notarized.dmg", linux: ".AppImage")

  on_macos do
    depends_on macos: :sonoma

    app "NotepadRR.app"
    binary "#{appdir}/NotepadRR.app/Contents/MacOS/NotepadRR", target: "nrr"

    uninstall quit: "me.ymg.notepadrr"

    # Application Support also holds the unsaved text.
    zap trash: [
      "~/Library/Application Scripts/me.ymg.notepadrr.finder",
      "~/Library/Application Scripts/me.ymg.notepadrr.quicklook",
      "~/Library/Application Support/me.ymg.notepadrr",
      "~/Library/Containers/me.ymg.notepadrr.finder",
      "~/Library/Containers/me.ymg.notepadrr.quicklook",
      "~/Library/Preferences/me.ymg.notepadrr.plist",
    ]
  end
  on_linux do
    app_image file, target: "NotepadRR.AppImage"
    binary file, target: "nrr"

    # The folder also holds the unsaved text.
    zap trash: "~/.local/share/notepadrr"
  end

  url "https://github.com/0xymg/notepadrr/releases/download/v#{version.csv.first}/#{file}"
  name "NotepadRR"
  desc "Text and source code editor inspired by Notepad++"
  homepage "https://github.com/0xymg/notepadrr"

  # Only stable releases count.
  livecheck do
    url :url
    regex(/^NotepadRR[._-]v?(\d+(?:\.\d+)+)[._-](\d+)[._-]#{os}#{arch}(?:-notarized\.dmg|\.AppImage)$/i)
    strategy :github_releases do |json, regex|
      json.flat_map do |release|
        next [] if release["draft"] || release["prerelease"]

        release["assets"]&.filter_map do |asset|
          match = asset["name"]&.match(regex)
          "#{match[1]},#{match[2]}" if match
        end
      end
    end
  end
end
