class Paraglide < Formula
  desc "Paraglide CLI"
  homepage "https://paraglide.sh"
  version "0.0.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.4/paraglide_darwin_arm64.tar.gz"
      sha256 "870695b90b66a10e924c8da04155c49803a3ae07d0f760b4c334efee3dbdfcde"
    else
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.4/paraglide_darwin_amd64.tar.gz"
      sha256 "b185f4a8bdc194f37a8b4c94b58cf9de341ccfbb7a35e3a38c11b195c66ea731"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.4/paraglide_linux_arm64.tar.gz"
      sha256 "e40c38af701dac5bfe62351381494f258b7771f8884f52c32913abb0864e2da0"
    else
      url "https://github.com/paraglidehq/releases/releases/download/cli%2Fv0.0.4/paraglide_linux_amd64.tar.gz"
      sha256 "bbd45af971aca8f6508707f2db25f9e9a25c5e2701554f4470108cd3aa75132c"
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
