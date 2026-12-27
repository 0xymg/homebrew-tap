cask "notepadrr" do
  arch arm: "arm64", intel: "x86_64"
  os linux: "linux-"

  version "1.0.2,87"
  sha256 arm:          "83d5f9e9de81ebbd5ac700755c16d0e9786ac526ba9cb7c7956763f0c90a5d40",
         intel:        "57a6077811d2acef7d33b132552473f06d9fce18655a84f19b1bad7aae64a35a",
         arm64_linux:  "ba98ddefbe354c7cf0801087353e704414c6c3552c46013a8d96483a627eb5e6",
         x86_64_linux: "4612d976e3da0994f440183dbf6ffcb8f7e728c6293369f356f1a983a5017cf5"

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
