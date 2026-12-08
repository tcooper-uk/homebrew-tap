class Forgetmenot < Formula
  desc "Remember notes and recall them by meaning, offline"
  homepage "https://github.com/tcooper-uk/forgetmenot"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/tcooper-uk/forgetmenot/releases/download/v#{version}/fmn-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "eaf5d4e22a04758579fbbf2501e51eee252a89d76dd8309ee68e8634e53a9d8a"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/tcooper-uk/forgetmenot/releases/download/v#{version}/fmn-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "493e3133f80aa5736f3434bb02ce67d8af13791b650b47d38a86aa3ce4d2239f"
  end

  def install
    bin.install "fmn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fmn --version")
  end
end
