class Ifg < Formula
  desc "Command-line client for IronForge (repos, issues, PRs, CI, releases)"
  homepage "https://github.com/lengyuqu/ifg"
  license "MIT"
  version "0.15.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.15.0/ifg-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "e8eb62cbf7763b1f48c315659b8aec82ee525f4fe964fb82ab3ebf1ab500895e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.15.0/ifg-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "51fb20f29184b4d1151396a6498190fcb3f41bb2821f3534edf112d7ae4cbc38"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.15.0/ifg-0.15.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "154e09e80236539878af86cb04946d1f271b9c190c8ceb93971bb85fa47a467f"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.15.0/ifg-0.15.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "73f23088317802eb3252c998f4abc0d65152b3c7a4c858662f2aac92982d2fca"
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
