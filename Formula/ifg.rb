class Ifg < Formula
  desc "Command-line client for IronForge (repos, issues, PRs, CI, releases)"
  homepage "https://github.com/lengyuqu/ifg"
  license "MIT"
  version "0.13.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.13.0/ifg-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "7c64a5ed410d8454d7bd29069312a364bb9c7095578dce57958f96afb1c77aab"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.13.0/ifg-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "651417d4ecba5a9d86309d79b099706f9d69ecd319b6233612839152afd756b9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.13.0/ifg-0.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "72f7c956290734de521bc668eb17ee0708fa6e4af34ddb4352be88f708249b70"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.13.0/ifg-0.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "25f0d1fab60d93b51101766e6b740f5a54b7e4dc906542e97b72114e7ba7f420"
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
