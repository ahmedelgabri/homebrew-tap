class Ccpeek < Formula
  desc "Explore your Claude Code history"
  homepage "https://github.com/ahmedelgabri/ccpeek"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.7.0/ccpeek-2.7.0-darwin-arm64.tar.gz"
      sha256 "dd7b28ebfa1cc95187d1bd561a3990c171d10a995cb81faa3cfe77a635248a34"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.7.0/ccpeek-2.7.0-darwin-amd64.tar.gz"
      sha256 "bca4a0b198a0713bf219de4bb7fd141807093b15761aeb223156869e3b4141c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.7.0/ccpeek-2.7.0-linux-arm64.tar.gz"
      sha256 "720e7322e63efffed159afec80e6f9197d4e83ab9a468771eb27af7a64d635f8"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.7.0/ccpeek-2.7.0-linux-amd64.tar.gz"
      sha256 "f013fb10ffbdc5791c10ba2bc066520c8ab943ee4a0a7b90390a4d1b3d200b2f"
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
