class Mave < Formula
  desc "Manage Mave videos, collections, and uploads from the command line"
  homepage "https://github.com/maveio/mave-cli"
  version "0.2.1"
  license "AGPL-3.0-or-later"

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/maveio/mave-cli/releases/download/v0.2.1/mave-0.2.1-macos_arm64.tar.gz"
      sha256 "2a70d7ea57214877c458b03f07a959dcc6c53f4929ba14f86f4f4f56f8f9b117"
    end
    on_intel do
      url "https://github.com/maveio/mave-cli/releases/download/v0.2.1/mave-0.2.1-macos_x86_64.tar.gz"
      sha256 "0cdd573c35e565d9a7dbb2aad983c428b5a4fa68a745e024c5015b312a6b4c64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maveio/mave-cli/releases/download/v0.2.1/mave-0.2.1-linux_arm64.tar.gz"
      sha256 "3a17d54bb52d19eebcff055c1d4049008b9db624502f50f838e21fcdcb648336"
    end
    on_intel do
      url "https://github.com/maveio/mave-cli/releases/download/v0.2.1/mave-0.2.1-linux_x86_64.tar.gz"
      sha256 "87af25d02c79a776ed7abaa1b28718e63f8f6336c7eb555184db417933ff37fd"
    end
  end

  def install
    bin.install "mave"
    pkgshare.install "LICENSE", "licenses", "THIRD_PARTY_NOTICES.md", "build-info.json"
  end

  test do
    ENV["MAVE_CONFIG_HOME"] = testpath/"config"
    ENV.delete("MAVE_TOKEN")
    assert_equal version.to_s, shell_output("#{bin}/mave --version").strip
    assert_match "mave videos list", shell_output("#{bin}/mave --help")
    result = JSON.parse(shell_output("#{bin}/mave upload-token test-subject --token test-secret"))
    assert_equal "test-subject", result.fetch("subject")
    assert_match "invalid option", shell_output("#{bin}/mave --invalid-option 2>&1", 1)
  end
end
