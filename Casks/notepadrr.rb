cask "notepadrr" do
  arch arm: "arm64", intel: "x86_64"
  os linux: "linux-"

  version "1.0.3,88"
  sha256 arm:          "f4e34407a28c27ec74a44423a4419da36fa07a6715ea6a71ff0d558a387b47fe",
         intel:        "7c8e32fcb7b84e0c8ad7d8dd915096c0f9cb7645d000d144e076bd314ff8e7e3",
         arm64_linux:  "9bc976d1cf39f7c6088fabd814a2a5fd46f0e42cda20ff1f98fb39648fe1235a",
         x86_64_linux: "083dfd84f053dba84d7777339dfb6e5517092ffd4453d7a4d14e3b0e8b7bdcce"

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
