cask "notepadrr" do
  arch arm: "arm64", intel: "x86_64"
  os linux: "linux-"

  version "1.0.1,86"
  sha256 arm:          "ee733dcecc726893cdc99e87430547d6f536c0853d7564057e38f918c9922449",
         intel:        "1b5b3618c6ecf08ddd1b942bbf78c3d5d5d3305cfea46eac40ebdbd4d5d663f1",
         arm64_linux:  "a9dabc13287bdce914d286065785cbb144c8f81135b58c87a67bef3ac748058a",
         x86_64_linux: "ec3102b53c23c0ff736269d8e9f74bdeb2baa3a4223f8acaab52182571e72879"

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
