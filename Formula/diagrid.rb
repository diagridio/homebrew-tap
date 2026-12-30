# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.12.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.12.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "3534a87aa3cec7b255040b80d8cb02addcd91bd5cb700ce0cdd77d8863c5541d"
    sha256 cellar: :any_skip_relocation, sonoma: "c51c6e1f59035a81fba0b7465048dfbc3331b512cd7f4d7b7f81ff5a956ea39b"
    sha256 cellar: :any_skip_relocation, arm64_linux: "372313cbded0c273509bc9479dd7bfc96596c2d13b879cee89e9260c1382bf6c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ae9efcfb9c0695afad34d856d516b8aa425a9d7e1ce2cfbf8c0e5f7c9f535ac9"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.12.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "e22a82fb49e3614e52de95b0961fcc3a677764825c86263d65e6ff79dab1bc0b"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.12.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "5c9dc679104b290d05f8af5e96d6fea831fbaf58a5f611debf9823d5f1afc2f7"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.12.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "8a7663e1dff32e34911df0e36cf3868e3310a0784a7399ddbb7a506b21dbb586"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.12.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "92cbf3440b224404853b0666915de28e099bc80668cfa98d100c155271a9535c"
    end
  end

  def install
    bin.install "diagrid"
    generate_completions_from_executable(bin/"diagrid", "completion")
  end

  test do
    assert_match "Version: #{version}", shell_output("#{bin}/diagrid version")
  end
end
