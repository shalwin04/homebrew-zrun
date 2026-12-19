class Zrun < Formula
  desc "Local-first coordination, review and landing layer for Claude Code and Codex agents"
  homepage "https://run.zerolock.si"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shalwin04/zrun/releases/download/v0.2.0/zrun-darwin-arm64.tar.gz"
      sha256 "81ca66d4e914fec0bb11c01e4b2c7f6fd7933941b68fc3a305bd0d6e086b09a8"
    end
    on_intel do
      url "https://github.com/shalwin04/zrun/releases/download/v0.2.0/zrun-darwin-x64.tar.gz"
      sha256 "0c42875cbbe34f520bfb580380cbb73bf918f1f8d9e028186c40f5fbe0d5769a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shalwin04/zrun/releases/download/v0.2.0/zrun-linux-arm64.tar.gz"
      sha256 "0dbce5e5b70786e41d823b388ebf9c07eecd8ab487bf9406fba45887d9a40fe3"
    end
    on_intel do
      url "https://github.com/shalwin04/zrun/releases/download/v0.2.0/zrun-linux-x64.tar.gz"
      sha256 "c4a778d92fa9d1a28069289f644e1323e8c3c67c18ff5b7b794ec36cd74488f6"
    end
  end

  depends_on "git"
  depends_on "tmux"

  def install
    bin.install "zrun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zrun --version")
  end
end
