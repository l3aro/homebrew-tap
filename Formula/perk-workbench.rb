class PerkWorkbench < Formula
  desc "Terminal UI for exploring databases"
  homepage "https://github.com/l3aro/perk-workbench"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/l3aro/perk-workbench/releases/download/v1.0.0/perk-workbench-darwin-arm64.tar.gz"
      sha256 "61ef554a7f069ea78d01885ca22b9ae7f8603a4b6aa197c22936c6183b07444a"
    else
      odie "perk-workbench currently supports Apple Silicon macOS only"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/l3aro/perk-workbench/releases/download/v1.0.0/perk-workbench-linux-arm64.tar.gz"
      sha256 "ed17690ae75d4f80e2a7438355d65b776e0729dc02689420293767d7bd6abc14"
    else
      url "https://github.com/l3aro/perk-workbench/releases/download/v1.0.0/perk-workbench-linux-amd64.tar.gz"
      sha256 "0a15c924ea58905a92c24a053346bdfb093821d4caa8054113bb6b1dede2dd67"
    end
  end

  def install
    bin.install "perk-workbench"
  end

  test do
    assert_match(/^perk-workbench \d+\.\d+\.\d+$/, shell_output("#{bin}/perk-workbench --version"))
  end
end
