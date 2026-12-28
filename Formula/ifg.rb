class Ifg < Formula
  desc "Command-line client for IronForge (repos, issues, PRs, CI, releases)"
  homepage "https://github.com/lengyuqu/ifg"
  license "MIT"
  version "0.16.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.16.0/ifg-0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "30ca01907339d05ef6f98ee575a1e8c83352f8b248a6686e9b7508dfdd0ccf26"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.16.0/ifg-0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "3434cf89de303dee0a4d4b8b8588d0f13384db0b3602d800c46fff9330d1f87d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.16.0/ifg-0.16.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c88d74f13ea37c11983da2e669719a389d4f4a7a4814c692d58653992527ad0d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.16.0/ifg-0.16.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2bd7d5e35634842e92a52e1b7700905a7133cb50f496db1fbd92d04ded6eb2e9"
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
