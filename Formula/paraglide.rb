class Paraglide < Formula
  desc "Paraglide CLI"
  homepage "https://paraglide.dev"
  version "0.0.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.1/paraglide_darwin_arm64.tar.gz"
      sha256 "2e5ae5829b8fc7dd0c65629d0772f5e73adba8bdb0abf5320010a805c735c74e"
    else
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.1/paraglide_darwin_amd64.tar.gz"
      sha256 "7383720fc2480735b85268868fca5e48beee9f60db8352f92dc747e2e306e361"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.1/paraglide_linux_arm64.tar.gz"
      sha256 "e9c8ebae84d014814c136d014b345aafc20f7b752c6c34523580882c254549bb"
    else
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.1/paraglide_linux_amd64.tar.gz"
      sha256 "52bb4ec7f58a55cd704004ecc05eefacd4362589659684d2a7aed669d979c37d"
    end
  end

  def install
    bin.install "paraglide"
  end

  test do
    system "#{bin}/paraglide", "version"
  end
end
