class Forgetmenot < Formula
  desc "Remember notes and recall them by meaning, offline"
  homepage "https://github.com/tcooper-uk/forgetmenot"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/tcooper-uk/forgetmenot/releases/download/v#{version}/fmn-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "db46356eff10d5c47904c2a37fec5b706690d3574fc54784698389e59e22ee4c"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/tcooper-uk/forgetmenot/releases/download/v#{version}/fmn-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1aa61e8c881faab938e7e950a82a0470415ecf74f80afde7dfde8ef2243bc1ed"
  end

  def install
    bin.install "fmn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fmn --version")
  end
end
