class Ato < Formula
  desc "Find EU personal data in code, fixtures and logs, confirmed by check digits"
  homepage "https://github.com/Clause-Eight/ato"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Clause-Eight/ato/releases/download/v2.0.2/ato_2.0.2_darwin_arm64.tar.gz"
      sha256 "32608c81ae57870977103e07bd2f6e19c56f9fe5095ed828ab1f3329aa9012f5"
    end
    on_intel do
      url "https://github.com/Clause-Eight/ato/releases/download/v2.0.2/ato_2.0.2_darwin_amd64.tar.gz"
      sha256 "f68b32c021a83f18b76d6c554615c8ff4b69e5de5f7b3e1740a046faceb9a6bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Clause-Eight/ato/releases/download/v2.0.2/ato_2.0.2_linux_arm64.tar.gz"
      sha256 "fa705f90d78d9d41d17f3928afd36b31b2962d6b076f6edb24ce25cf8345a631"
    end
    on_intel do
      url "https://github.com/Clause-Eight/ato/releases/download/v2.0.2/ato_2.0.2_linux_amd64.tar.gz"
      sha256 "8ae0255100cc807080f1b1d87b07645d46064c663716f50d061ca375a75b0bdd"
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
