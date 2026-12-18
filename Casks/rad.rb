cask "rad" do
  version "35"
  sha256 "2a9d19ac79ea374d474c5f1f1bb2e9e4507e838251a28fef49fc4c98774b3b89"

  url "https://github.com/igr/rad/releases/download/v#{version}/RAD-#{version}.zip"
  name "RAD"
  desc "Browse code, review Git changes and run AI CLIs on local projects"
  homepage "https://github.com/igr/rad"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "RAD.app"

  zap trash: [
    "~/.config/rad",
    "~/Library/Application Support/RAD",
  ]
end
