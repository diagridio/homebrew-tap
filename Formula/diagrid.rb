# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.152.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.152.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "12456d85fd8956dc94add00d2d8c39680177e156069fcc12b5b82084dd5bfae7"
    sha256 cellar: :any_skip_relocation, sonoma: "041a7347f6ce111a2651c9f00ccf42f8050d7d16ca7c07175c3b92bc0c850216"
    sha256 cellar: :any_skip_relocation, arm64_linux: "baaf3434406929f58179093ba887815035781eb9cf9ab95e6dfaacf0db640319"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9590bee0f19f057e66fdf112d807795da6621d0159aca36b27ed566e13104e6b"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.152.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "9af89a21cef1d69c4f5a10d05be594da5d6a2af70cd67a2519c838bf248a4fa7"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.152.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "22151b4b25c3414b927c6d27cd8fcc920883a515717fd8cde4d3d94ece1966dc"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.152.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "134b59aeb286c086e5f20a405c906726a1f2ed144cc383bc546e2e87e356b4bb"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.152.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "69955be831bb14bae3a7505894d93c68d4dac83ef1da868d47ca73b21f354e0e"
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
