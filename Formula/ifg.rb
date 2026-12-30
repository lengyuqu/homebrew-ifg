class Ifg < Formula
  desc "Command-line client for IronForge (repos, issues, PRs, CI, releases)"
  homepage "https://github.com/lengyuqu/ifg"
  license "MIT"
  version "0.17.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.17.0/ifg-0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "98f564189dc56d311868a360b39b71dce7c89300ef0d5e382d87507a40738c7c"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.17.0/ifg-0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "c6fe5d4f6cec174e793fd34d5e3f856427fdaf0c837d4c1b2a89bf388c5f6fdd"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.17.0/ifg-0.17.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2f8712621f5120a794eb0aff16ecb1917f084eb89b99d25a64a3ec180f8cfc0e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.17.0/ifg-0.17.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b7d12bc153b676c20b722cdf9fda18bb5d6dd0f9e608fc8d92ac7e637f1d1a19"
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
