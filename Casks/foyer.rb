cask "foyer" do
  arch arm: "arm64", intel: "amd64"

  version "1.5.3"
  sha256 arm:   "2c66a582988d49f6a54e76e7864c8836b672055ec68097a52cbd861f66823d2b",
         intel: "000640b3795a9ae0195ab1d9e236b33ec22c91f14191dba89ed86b286b33996d"

  url "https://github.com/pinweb/foyer-releases/releases/download/v#{version}/Foyer-#{version}-macos-#{arch}.dmg"
  name "Foyer"
  desc "Manage local development servers and background services"
  homepage "https://foyer.pinweb.io/"

  livecheck do
    url "https://github.com/pinweb/foyer-releases/releases/latest"
    regex(%r{/releases/tag/v?(\d+(?:\.\d+)+)$}i)
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :monterey

  app "Foyer.app"
end
