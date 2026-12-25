cask "notepadrr" do
  version "1.0.0-rc.2,82"
  sha256 "e8b15ec6903d8a02e84ab2c3bedc14b88744b5015ddf5641c03d387b470414ba"

  url "https://github.com/0xymg/notepadrr/releases/download/v#{version.csv.first}/NotepadRR-#{version.csv.first}-#{version.csv.second}-arm64-notarized.dmg"
  name "NotepadRR"
  desc "Text and source code editor inspired by Notepad++"
  homepage "https://github.com/0xymg/notepadrr"

  # Release candidates count until there is a stable release.
  livecheck do
    url :url
    regex(/^NotepadRR[._-]v?(\d+(?:\.\d+)+(?:-rc\.\d+)?)[._-](\d+)[._-]arm64[._-]notarized\.dmg$/i)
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

  depends_on arch: :arm64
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
