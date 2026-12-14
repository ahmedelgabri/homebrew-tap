class Ccpeek < Formula
  desc "Explore your Claude Code history"
  homepage "https://github.com/ahmedelgabri/ccpeek"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.0.0/ccpeek-3.0.0-darwin-arm64.tar.gz"
      sha256 "3fd62e15f47bd7e2a29616e2a90d4269baeccdad1c7e3498f2dfe565f3a59f4b"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.0.0/ccpeek-3.0.0-darwin-amd64.tar.gz"
      sha256 "316fc12d3662372f55cf6151a8e72bf26e31b7fcf8e5f6442f7d21d12ae555c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.0.0/ccpeek-3.0.0-linux-arm64.tar.gz"
      sha256 "6af1b89c9cc60822d99e5e3f5936fc2959a28caf3104c1a36906708b5b01a61c"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.0.0/ccpeek-3.0.0-linux-amd64.tar.gz"
      sha256 "b9336ee5083af8d222a12978889a46d77318d6b9ed5677c7e66dcd5b44fc82bb"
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
