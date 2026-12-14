class GitWt < Formula
  desc "Git custom command that enhances Git's native worktree functionality"
  homepage "https://github.com/ahmedelgabri/git-wt"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ahmedelgabri/git-wt/releases/download/v3.1.1/git-wt-3.1.1-darwin-amd64.tar.gz"
      sha256 "fb9bfb547e3af57645f28d12eea87ea62baec8afea1860e295abace121dcf658"
    end

    on_arm do
      url "https://github.com/ahmedelgabri/git-wt/releases/download/v3.1.1/git-wt-3.1.1-darwin-arm64.tar.gz"
      sha256 "cb8abc286c651235e2d47efedac294c2230edceb082cdf0b4a024e60edcd27b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ahmedelgabri/git-wt/releases/download/v3.1.1/git-wt-3.1.1-linux-amd64.tar.gz"
      sha256 "40686d5db8fe76ad400a4901510db2fbac65dbca01b9ca767c361d510fdd6dfb"
    end

    on_arm do
      url "https://github.com/ahmedelgabri/git-wt/releases/download/v3.1.1/git-wt-3.1.1-linux-arm64.tar.gz"
      sha256 "3162422b274baa0e0d4446d7d5b5347c4a45f814c2f59243ff8684e26f1a3f60"
    end
  end

  depends_on "git"

  def install
    bin.install "git-wt"
    bash_completion.install "completions/git-wt.bash" => "git-wt"
    zsh_completion.install "completions/_git-wt"
    zsh_completion.install "completions/_git_wt"
    fish_completion.install "completions/git-wt.fish"
    man1.install Dir["man/*.1"]
  end

  test do
    system bin/"git-wt", "--help"
  end
end
