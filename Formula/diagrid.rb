# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.148.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.148.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "ced2cd52d6fe15a6133e4a55e073d93e0c5d661521625a26f6fc8e875d836113"
    sha256 cellar: :any_skip_relocation, sonoma: "40cfb52d28133aba626bc46b8bafae8df0cd0c3536cb79851c066fb5037dee33"
    sha256 cellar: :any_skip_relocation, arm64_linux: "39afc6de3cad43981b74e5e2ee51869b8684012f2f61fe1e42aa0b6cdf44f23c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b9ff970a8860b4aa4f719b25b3b05eb65791f92667431b9cc109250ebd5ef746"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.148.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "893619724a5d57f99739893b9339918ef643caf692a918e2ab1bc5b0057fd3c6"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.148.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "9e8f80dcba2f9f31245dc4dc1143e2b8631be772a3e766b88f6af07bae54fd88"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.148.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "9b20eefd81d4858b323892335948d21ce119f3d586bdcb4f554abc94556edfc1"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.148.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "fce40eab94523ed4addf481181e771c7f33b46e7909c5716178db6eeada245cb"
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
