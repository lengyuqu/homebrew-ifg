class Ifg < Formula
  desc "Command-line client for IronForge (repos, issues, PRs, CI, releases)"
  homepage "https://github.com/lengyuqu/ifg"
  license "MIT"
  version "0.9.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.9.2/ifg-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "876072464d7507da1cbf04ec5d6de3bb326e856d4260552a4de7791fe3a169f2"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.9.2/ifg-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "e8e05c1e0081c8bceb336dca775ed9d0df1566a5e2b569ff2c2f10be85588c58"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.9.2/ifg-0.9.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f83016c08b655a89e1a6ee225f8140c188b960cb33917a84100b55c9cd347200"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.9.2/ifg-0.9.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "48d4152d225f07a3d7e1fd2c35e5cf0a1b6789fbdd02d03559514f255a80b446"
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
