class Ccpeek < Formula
  desc "Explore your Claude Code history"
  homepage "https://github.com/ahmedelgabri/ccpeek"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.0/ccpeek-3.1.0-darwin-arm64.tar.gz"
      sha256 "e16a42f562884c401e07ed1505d88aef3614ec3765824c2882be1284b23782e3"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.0/ccpeek-3.1.0-darwin-amd64.tar.gz"
      sha256 "baedb971743be42a0eaffc52aacbb335ecdfdd8bd3148f9df32e1c5689641f09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.0/ccpeek-3.1.0-linux-arm64.tar.gz"
      sha256 "abecff4ab11006ebc0f3c6341a0e5c619f620a28449926f2772160df114404f0"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v3.1.0/ccpeek-3.1.0-linux-amd64.tar.gz"
      sha256 "64a233a930e95b40b9f02d7a857ddb0629f2d352c05e4478fe628f08b0ef1f04"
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
