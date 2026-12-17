class Ccpeek < Formula
  desc "Explore your Claude Code history"
  homepage "https://github.com/ahmedelgabri/ccpeek"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.2/ccpeek-3.1.2-darwin-arm64.tar.gz"
      sha256 "6350374c892bb9a0a250ceb666a90cce64225e5d3428ab6bc3f66de1dd7af91c"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.2/ccpeek-3.1.2-darwin-amd64.tar.gz"
      sha256 "69bd52378cc7ed677fe81079b6baa089d2bed107c847a0717943a6169e6f4784"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.2/ccpeek-3.1.2-linux-arm64.tar.gz"
      sha256 "f8f075d0775b0957a7bbd593f16f5616233e208b59055bad18603d4c98f6627a"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.2/ccpeek-3.1.2-linux-amd64.tar.gz"
      sha256 "794d61f184df5516659ce41552d5357d03422a1fb057b1d7ed253568abcae692"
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
