cask "notepadrr" do
  arch arm: "arm64", intel: "x86_64"
  os linux: "linux-"

  version "1.0.0-rc.3,83"
  sha256 arm:          "8aaabf9b5ef5ed8481ab7958a82513895ab0346c1d48e7781051ad57016ada03",
         intel:        "f44a340ea96c00533aa264558cefdd0c79548de5ee176b843bfecab34c355f72",
         arm64_linux:  "bc760cee0592e30ee60b74185b46997544eb60139887d5d72724cb6291150e00",
         x86_64_linux: "b5690905b89e4b6dc0c25ab2565bea3308b117387096af61d070e4e0199f471c"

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

  # Release candidates count until there is a stable release.
  livecheck do
    url :url
    regex(/^NotepadRR[._-]v?(\d+(?:\.\d+)+(?:-rc\.\d+)?)[._-](\d+)[._-]#{os}#{arch}(?:-notarized\.dmg|\.AppImage)$/i)
    strategy :github_releases do |json, regex|
      json.flat_map do |release|
        next [] if release["draft"]

        release["assets"]&.filter_map do |asset|
          match = asset["name"]&.match(regex)
          "#{match[1]},#{match[2]}" if match
        end
      end
    end
  end
end
