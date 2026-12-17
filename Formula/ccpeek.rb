class Ccpeek < Formula
  desc "Explore your Claude Code history"
  homepage "https://github.com/ahmedelgabri/ccpeek"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.1/ccpeek-3.1.1-darwin-arm64.tar.gz"
      sha256 "e765b3c3ed53a72ad43c736aa57e22df385dead258c831aba576390dc5fcd5d9"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.1/ccpeek-3.1.1-darwin-amd64.tar.gz"
      sha256 "d1df31d62e822cf37203dbf3688750a5b8c90b99a417a9ed3d759a7e11e7ab41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.1/ccpeek-3.1.1-linux-arm64.tar.gz"
      sha256 "9dbe70a62530b39ca7d65769d49c9341416cfd20c6b56f7599ca43020b61b10f"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.1/ccpeek-3.1.1-linux-amd64.tar.gz"
      sha256 "573037a4e568483dc0a44de654e3581e0bebfb03fb9e22c7e81aa64407eaf8eb"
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
