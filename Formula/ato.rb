class Ato < Formula
  desc "Find EU personal data in code, fixtures and logs, confirmed by check digits"
  homepage "https://github.com/Clause-Eight/ato"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Clause-Eight/ato/releases/download/v2.1.0/ato_2.1.0_darwin_arm64.tar.gz"
      sha256 "5c50480fbe28c38711f3697d11107d28b8623ca503fdb4b3e9c092da6841b671"
    end
    on_intel do
      url "https://github.com/Clause-Eight/ato/releases/download/v2.1.0/ato_2.1.0_darwin_amd64.tar.gz"
      sha256 "3a6e4bd0174befcdd6c75225301970bbdaddc1f33ada5e7afac382be46fd5a98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Clause-Eight/ato/releases/download/v2.1.0/ato_2.1.0_linux_arm64.tar.gz"
      sha256 "31f94660bdef90107205b968698946a0460913584eff37973fcfdf9768fa75e3"
    end
    on_intel do
      url "https://github.com/Clause-Eight/ato/releases/download/v2.1.0/ato_2.1.0_linux_amd64.tar.gz"
      sha256 "d331ca5cbdabfd83e9fed16174e2a503e5e2ef014207062031d0fb3ccb988549"
    end
  end

  def install
    bin.install "ato"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ato version")
    (testpath/"clean.txt").write "nothing personal here\n"
    assert_match "No personal data found", shell_output("#{bin}/ato scan --no-git #{testpath}")
  end
end
