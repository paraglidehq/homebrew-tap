class Paraglide < Formula
  desc "Paraglide CLI"
  homepage "https://paraglide.dev"
  version "0.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv#{version}/paraglide_darwin_arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv#{version}/paraglide_darwin_amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv#{version}/paraglide_linux_arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv#{version}/paraglide_linux_amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "paraglide"
  end

  test do
    system "#{bin}/paraglide", "version"
  end
end
