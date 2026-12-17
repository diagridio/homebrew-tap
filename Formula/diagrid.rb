# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.4.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.4.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8e7ddf3dc02a5780d7196432f1dfbe899cf5165abee8fec3d81e78a8d716ef85"
    sha256 cellar: :any_skip_relocation, sonoma: "267d2af6ce697112f10e07c576c560b3d1c0fdbd3937bb06f6de0f728fd1ca52"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0821cdba1558df7a493ef8528025834dfbce06aeaec94c4ebea48b8d84d85618"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "11449cd70aae92b741599ea19ebbecb0b4533391f702f2a88ae48f56151a34cf"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.4.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "cf47097ffa53bcb3b5cf31bb71c5397d4325bc42f7cb9e03cec7c49a1bebc35d"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.4.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "843a8082762845e6bc1601c51c5ba44d89fc913fe17469116b65aefc093194e3"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.4.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "ed2d264780aa21a584f42bbcb978797eb5e846f0c5b98448cf02b8468ca1ad41"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.4.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "4fd1fe30f3c6242446a4e696a898fbf7a71a5111aeee0554c0973533bd94535d"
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
