class GitWt < Formula
  desc "Git custom command that enhances Git's native worktree functionality"
  homepage "https://github.com/ahmedelgabri/git-wt"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ahmedelgabri/git-wt/releases/download/v4.0.0/git-wt-4.0.0-darwin-amd64.tar.gz"
      sha256 "4bb98ce6de057601fde21e7150a46c376b282c44b0bcfeed98586fd049d03365"
    end

    on_arm do
      url "https://github.com/ahmedelgabri/git-wt/releases/download/v4.0.0/git-wt-4.0.0-darwin-arm64.tar.gz"
      sha256 "a5be5bb077649e9801fdacd88a8c75eaab127ec9a4f350d45f75e83cf5c80940"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ahmedelgabri/git-wt/releases/download/v4.0.0/git-wt-4.0.0-linux-amd64.tar.gz"
      sha256 "52e213454d893f268dfdeb4cf00d766591ddbadf80324f0cd954723ae623d1e1"
    end

    on_arm do
      url "https://github.com/ahmedelgabri/git-wt/releases/download/v4.0.0/git-wt-4.0.0-linux-arm64.tar.gz"
      sha256 "ab71c2ce035abdcfe6d4194d028d5085c9a7f998e02de6adef52ad2724a0f5d4"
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
