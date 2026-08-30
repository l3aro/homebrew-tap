class PerkWorkbench < Formula
  desc "Terminal UI for exploring databases"
  homepage "https://github.com/l3aro/perk-workbench"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/l3aro/perk-workbench/releases/download/v0.11.1/perk-workbench-darwin-arm64.tar.gz"
      sha256 "746fe7f8022943b4990468d904ca345cf6488e0065e88ba7832d766c4a708367"
    else
      odie "perk-workbench currently supports Apple Silicon macOS only"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/l3aro/perk-workbench/releases/download/v0.11.1/perk-workbench-linux-arm64.tar.gz"
      sha256 "97e15ba77f9521328efd6f0ded7935d3afc59fee8b155100a4b57c370520faef"
    else
      url "https://github.com/l3aro/perk-workbench/releases/download/v0.11.1/perk-workbench-linux-amd64.tar.gz"
      sha256 "9bca16696e0703c9e77dc740de8d7dd54931bbc26dc05c91b1744b3ee4861f78"
    end
  end

  def install
    bin.install "perk-workbench"
  end

  test do
    assert_match(/^perk-workbench \d+\.\d+\.\d+$/, shell_output("#{bin}/perk-workbench --version"))
  end
end
