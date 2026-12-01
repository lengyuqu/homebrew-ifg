class Ifg < Formula
  desc "Command-line client for IronForge (repos, issues, PRs, CI, releases)"
  homepage "https://github.com/lengyuqu/ifg"
  license "MIT"
  version "0.10.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.10.0/ifg-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "56819540cf5bb6cfa078f2f645e0963e17d168e5ca7f3fde68ec4362c213d4ff"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.10.0/ifg-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "b52ac6e0016f9f64fea4f67af25673a01770db77706f6c539ba1ad1b55c068c5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.10.0/ifg-0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "68c7b6abf794224438275676983de4d5656228db93a80b65f145929d7aacf85c"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.10.0/ifg-0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5bd3950858a0495b137b6de4f77dd607d63dd2ec221fd0f4fba91438a94139f4"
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
