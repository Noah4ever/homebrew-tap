class SshconfigLint < Formula
  desc "Linter for OpenSSH client config files"
  homepage "https://github.com/Noah4ever/sshconfig-lint"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Noah4ever/sshconfig-lint/releases/download/v1.0.0/sshconfig-lint-macos-arm64.tar.gz"
      sha256 "32f536224843b7c153f1f5fdb9b5f782ea2b029206944ed418d8994c141609ea"
    else
      url "https://github.com/Noah4ever/sshconfig-lint/releases/download/v1.0.0/sshconfig-lint-macos-x86_64.tar.gz"
      sha256 "a3d33a493867ed64317b48c13d5ded894a4e9af0adcfca2b39b5a686a4703932"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Noah4ever/sshconfig-lint/releases/download/v1.0.0/sshconfig-lint-linux-arm64.tar.gz"
      sha256 "2f77f75fe9390ead9921a5f397d64502b4f35cf2fd7a2a6ca4f17be4cdfc91d5"
    else
      url "https://github.com/Noah4ever/sshconfig-lint/releases/download/v1.0.0/sshconfig-lint-linux-x86_64.tar.gz"
      sha256 "688c41d27603e8a8feb5d5e822e86f79b16865d11887984c12bb75f18b93ea6b"
    end
  end

  def install
    executable = if OS.mac?
      Hardware::CPU.arm? ? "sshconfig-lint-macos-arm64" : "sshconfig-lint-macos-x86_64"
    elsif Hardware::CPU.arm?
      "sshconfig-lint-linux-arm64"
    else
      "sshconfig-lint-linux-x86_64"
    end
    bin.install executable => "sshconfig-lint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshconfig-lint --version")
  end
end
