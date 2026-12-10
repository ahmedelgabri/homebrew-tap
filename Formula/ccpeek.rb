class Ccpeek < Formula
  desc "Explore your Claude Code history"
  homepage "https://github.com/ahmedelgabri/ccpeek"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.6.0/ccpeek-2.6.0-darwin-arm64.tar.gz"
      sha256 "33818b84c5a9f50457fff3d0619a5200f22552e91dfc9295d7f2dc893df6e403"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.6.0/ccpeek-2.6.0-darwin-amd64.tar.gz"
      sha256 "3c5c7abddce691e9d1da39feca49db67f416b476d17ca440a36419200367b72d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.6.0/ccpeek-2.6.0-linux-arm64.tar.gz"
      sha256 "cd0cf4bfcc0d0d3d86507e9d3aee8fe3a229c0a25402024b6cd1705aaede3cd7"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.6.0/ccpeek-2.6.0-linux-amd64.tar.gz"
      sha256 "5f54d8991d081025a6537dd8feb1586ac67290d67311eb8766e313a2fc9d8ecc"
    end
  end

  def install
    bin.install "ccpeek"
    bash_completion.install "completions/ccpeek.bash" => "ccpeek"
    zsh_completion.install "completions/_ccpeek"
    fish_completion.install "completions/ccpeek.fish"
    man1.install Dir["man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccpeek --version")
  end
end
