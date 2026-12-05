class Ccpeek < Formula
  desc "Explore your Claude Code history"
  homepage "https://github.com/ahmedelgabri/ccpeek"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.5.0/ccpeek-2.5.0-darwin-arm64.tar.gz"
      sha256 "aa57412d73700730c295e78651def7efafaafbb7d1557de6521afdac3cab08a1"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.5.0/ccpeek-2.5.0-darwin-amd64.tar.gz"
      sha256 "3ac71fb6f156f1c8c39a5c311b2669e9e5f60b2e6b35811b10bd12630d46e07c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.5.0/ccpeek-2.5.0-linux-arm64.tar.gz"
      sha256 "0d81cc343390702ed420c613256b8e11c7082fab1998830e23083453666601e1"
    end
    on_intel do
      url "https://github.com/ahmedelgabri/ccpeek/releases/download/v2.5.0/ccpeek-2.5.0-linux-amd64.tar.gz"
      sha256 "56f289f17bd1bd1f293b996316a649dbfe0d95904195c6198aafc99dd0d0547c"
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
