class Ccpeek < Formula
  desc "Explore your Claude Code history"
  homepage "https://github.com/ahmedelgabri/ccpeek"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.3/ccpeek-3.1.3-darwin-arm64.tar.gz"
      sha256 "49e6b1a1b328a1228f4a1c0ed1f276b8439e777915ea8153a2ea238a1c75cfc7"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.3/ccpeek-3.1.3-darwin-amd64.tar.gz"
      sha256 "02fd09ae53693cdf1afadbd5ed998107d5e32fd0f412f1eadd07a76927ca3d19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.3/ccpeek-3.1.3-linux-arm64.tar.gz"
      sha256 "15dcda630f44e8ed801734661022da05d78ade50c504bfcfc084a340a3ad0238"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.3/ccpeek-3.1.3-linux-amd64.tar.gz"
      sha256 "cad794c97d8dec8775a504e886136c69bbdae523787c7f93e6db6989acee3028"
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
