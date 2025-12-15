class Paraglide < Formula
  desc "Paraglide CLI"
  homepage "https://paraglide.dev"
  version "0.0.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.2/paraglide_darwin_arm64.tar.gz"
      sha256 "b884ed3ba5e2e666ca99f14994ee2186baad6e7bce78314ae5c881ce395859f5"
    else
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.2/paraglide_darwin_amd64.tar.gz"
      sha256 "e5ae6c3a287ae3d80958222e10dbe22315697935c3b63dc80abfb67ac3956243"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.2/paraglide_linux_arm64.tar.gz"
      sha256 "91b045eb4f2e62d2b307640a9872bf62b633772b28df66fbafe429c2f0aaee66"
    else
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.2/paraglide_linux_amd64.tar.gz"
      sha256 "cdcf0f1304db260b7b5b19de5fc2dd9ffea46bc87852462279777f0f0a5307db"
    end
  end

  def install
    bin.install "paraglide"
    bin.install_symlink "paraglide" => "glide"
  end

  test do
    system "#{bin}/paraglide", "version"
    system "#{bin}/glide", "version"
  end
end
