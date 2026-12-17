class PerkWorkbench < Formula
  desc "Terminal UI for exploring databases"
  homepage "https://github.com/l3aro/perk-workbench"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/l3aro/perk-workbench/releases/download/v1.1.0/perk-workbench-darwin-arm64.tar.gz"
      sha256 "6841fc8c9671e6a0a5991de91ab95e9a956635ea621348bd33bdd49faab4af3e"
    else
      odie "perk-workbench currently supports Apple Silicon macOS only"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/l3aro/perk-workbench/releases/download/v1.1.0/perk-workbench-linux-arm64.tar.gz"
      sha256 "02fad29d097c7e8714ca1a732b5e272be0593b989a117722c77ae2ec2596ca0c"
    else
      url "https://github.com/l3aro/perk-workbench/releases/download/v1.1.0/perk-workbench-linux-amd64.tar.gz"
      sha256 "15a530eb23bb0b3e23d7a0218a3aa89327bcf824b1818feff477148987d2166b"
    end
  end

  def install
    bin.install "perk-workbench"
  end

  test do
    assert_match(/^perk-workbench \d+\.\d+\.\d+$/, shell_output("#{bin}/perk-workbench --version"))
  end
end
