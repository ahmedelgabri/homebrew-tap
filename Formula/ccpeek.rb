class Ccpeek < Formula
  desc "Explore your Claude Code history"
  homepage "https://github.com/ahmedelgabri/ccpeek"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.4.0/ccpeek-2.4.0-darwin-arm64.tar.gz"
      sha256 "bffd09e1e47d0f8564bc4bbe5bed5181dfec3fdcbf71c7e2fa58766c82f91031"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.4.0/ccpeek-2.4.0-darwin-amd64.tar.gz"
      sha256 "27853c4e291c466695eeff8c316c56c33bca599c71fc15e3d09e2d19f4b7df2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.4.0/ccpeek-2.4.0-linux-arm64.tar.gz"
      sha256 "650d0e47c18d63677991554dfffbf8fedbc026b3dc7c1afa2fc25cc59fdcb334"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.4.0/ccpeek-2.4.0-linux-amd64.tar.gz"
      sha256 "83036162b83dfe4c37e392540692b1e0b4e1b5dc81407da829974675bd7659c4"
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
