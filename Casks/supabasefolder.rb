cask "supabasefolder" do
  version "1.1.0"
  sha256 "67b06285e88388010dff090a497ec924e65215c97351877eb240940fc0d97da3"

  url "https://github.com/zacfink/SupaBaseFolder/releases/download/v#{version}/SupaBaseFolder.zip"
  name "SupaBaseFolder"
  desc "Menu bar app that keeps Supabase tables live as files"
  homepage "https://github.com/zacfink/SupaBaseFolder"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SupaBaseFolder.app"

  # ponytail: ad-hoc signed, so clear quarantine; drop this once the app is notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "SupaBaseFolder.app"],
        chdir:          ".",
        writable_paths: ["SupaBaseFolder.app"],
        writable_base:  :appdir
  end
end
