class Ifg < Formula
  desc "Command-line client for IronForge (repos, issues, PRs, CI, releases)"
  homepage "https://github.com/lengyuqu/ifg"
  license "MIT"
  version "0.12.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.12.0/ifg-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "e648dff6a1cbed16157e7fa240a219147162c1d03278ecf9528ba2318776cae4"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.12.0/ifg-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "9097d057c9e93bbc2c48388d712bc64ed48d711b9d2551bc8961d32fd1f4fbb2"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.12.0/ifg-0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1868230bbaf51f5950f25c8924bbc9781fdf39d8e13108c2a6c06a1607dc94f8"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/lengyuqu/ifg/releases/download/v0.12.0/ifg-0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1a9423070e1b8e7bf71eed31d0ff951dda6c1c534914ec469a1e527024a42426"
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
