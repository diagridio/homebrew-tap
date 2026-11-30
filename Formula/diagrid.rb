# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.144.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.144.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "f04c3edc10161171b8b85b35facfabfff50baccef87e83be2c6167f1abbfd9f3"
    sha256 cellar: :any_skip_relocation, sonoma: "660991a06f41a225ab462f2d1e2db682615ed162da2b1caef46ed23e19cf5738"
    sha256 cellar: :any_skip_relocation, arm64_linux: "bcdf8d9fcbbded56734f71f158fcdf6b8a04f7549a88c498a2d9d75efaa5d226"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7c042ff30e7524477cad9df4140e5f7b129681828b15d85548322645c685c359"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.144.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "8324172df638ce63471d7fd7cf83a5d56b9e7ead353badbe6a250a20946d0d52"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.144.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "8239229380e25545e38a4b03fd4da8dec6a4f34d50eafe869204f15201dd00ba"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.144.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "1266159313ba95ada440321da096a5c019302a5311a409da4e7f0c51b94b7b7b"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.144.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "378d47757fa38ae63f70fc9bf611bc34109effc8c633ff9f978394f27339f5fb"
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
