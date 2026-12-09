class Mave < Formula
  desc "Manage Mave videos, collections, and uploads from the command line"
  homepage "https://github.com/maveio/mave-cli"
  version "0.2.2"
  license "AGPL-3.0-or-later"

  on_macos do
    depends_on macos: :ventura
    on_arm do
      url "https://github.com/maveio/mave-cli/releases/download/v0.2.2/mave-0.2.2-macos_arm64.tar.gz"
      sha256 "75cb47c6d2e6bde5d2a039d899b741cf8d4e6b7ff161a7d6806bfb8385e5da19"
    end
    on_intel do
      url "https://github.com/maveio/mave-cli/releases/download/v0.2.2/mave-0.2.2-macos_x86_64.tar.gz"
      sha256 "74c39e2f14d227f39c083abaa0cb3cf2a08977064cde15dd9e8fc2e4813a271a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maveio/mave-cli/releases/download/v0.2.2/mave-0.2.2-linux_arm64.tar.gz"
      sha256 "4b35c221fc33168f2b6d47f51c4baaa2a3c956e17a930cdbf41e3025e16ab12a"
    end
    on_intel do
      url "https://github.com/maveio/mave-cli/releases/download/v0.2.2/mave-0.2.2-linux_x86_64.tar.gz"
      sha256 "6f19f8415376aa856338aa76978aa1bb9ce5411772da60c8c59840006d0a1095"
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
