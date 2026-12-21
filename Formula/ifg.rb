class Ifg < Formula
  desc "Command-line client for IronForge (repos, issues, PRs, CI, releases)"
  homepage "https://github.com/lengyuqu/ifg"
  license "MIT"
  version "0.11.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.11.0/ifg-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "2f39fa27f4b592162c9e91d5a69827f8f6f06463431861218b32eefdc3dec1fc"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.11.0/ifg-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "a8897aaa357392ea9b9bb9be3368e15e89f72ec040126f3fa79080c7ebd8237f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.11.0/ifg-0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "40fba0635273d490c1d5551a4ce515e90a628db8f1564bfa803ee7fd81d0b4c3"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.11.0/ifg-0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c93325935866ee596f761522707bf934f29ccccf662ad6db54b9f5057a756021"
    end
  end

  def install
    bin.install "ifg"
    # The release archive ships the generated man pages alongside the binary.
    man1.install Dir["man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ifg --version")
  end
end
