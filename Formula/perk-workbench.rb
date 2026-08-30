class PerkWorkbench < Formula
  desc "Terminal UI for exploring databases"
  homepage "https://github.com/l3aro/perk-workbench"
  version "0.11.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/l3aro/perk-workbench/releases/download/v0.11.1/perk-workbench-darwin-arm64.tar.gz"
      sha256 "e04be04d4a0a443e95b77ae3c2314363119b20effc8b852604937b1c7a73a5ff"
    else
      odie "perk-workbench currently supports Apple Silicon macOS only"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/l3aro/perk-workbench/releases/download/v0.11.1/perk-workbench-linux-arm64.tar.gz"
      sha256 "63a9761f0e87d0f2d05bfb9ab5abc0536e15537d055b087ebab892349b1c28c8"
    else
      url "https://github.com/l3aro/perk-workbench/releases/download/v0.11.1/perk-workbench-linux-amd64.tar.gz"
      sha256 "789da9420a10f4e3c648a76f2be4deea7425cec5b3c108815a7386f763b373a3"
    end
  end

  def install
    bin.install "perk-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/perk-workbench --version")
  end
end
