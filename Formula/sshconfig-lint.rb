class SshconfigLint < Formula
  desc "Linter for OpenSSH client config files"
  homepage "https://github.com/Noah4ever/sshconfig-lint"
  license "MIT"
  version "0.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Noah4ever/sshconfig-lint/releases/download/v#{version}/sshconfig-lint-macos-arm64.tar.gz"
      sha256 "fbf8dce82ccfb4fbf2e99d291a596d67f85a06d0fd015f28a820e06dcd3109d3""
    else
      url "https://github.com/Noah4ever/sshconfig-lint/releases/download/v#{version}/sshconfig-lint-macos-x86_64.tar.gz"
      sha256 "c3f4574592dd8a558d5b10b738816dc7bbbc354bc14d8e214297a9d5af33ba21""
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Noah4ever/sshconfig-lint/releases/download/v#{version}/sshconfig-lint-linux-arm64.tar.gz"
      sha256 "ccaa5781db1c300c17056ad19bc412a5cfc8b63b26f55905e47e7e42e824e329""
    else
      url "https://github.com/Noah4ever/sshconfig-lint/releases/download/v#{version}/sshconfig-lint-linux-x86_64.tar.gz"
      sha256 "0405e838a30edda52f258782d6130cdd0ad270252092499b4191da7579f5d3b1""
    end
  end

  def install
    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "sshconfig-lint-macos-arm64" => "sshconfig-lint"
      else
        bin.install "sshconfig-lint-macos-x86_64" => "sshconfig-lint"
      end
    else
      if Hardware::CPU.arm?
        bin.install "sshconfig-lint-linux-arm64" => "sshconfig-lint"
      else
        bin.install "sshconfig-lint-linux-x86_64" => "sshconfig-lint"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshconfig-lint --version")
  end
end
