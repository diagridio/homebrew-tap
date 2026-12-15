# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.3.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.3.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "6beef94b5ab237f75774644d8a0d3925073d28e5241fb2a6d3ae0a177da6ec17"
    sha256 cellar: :any_skip_relocation, sonoma: "3dc0902f5a71cadb4d5a91538d008a5465141b154359a2889a5623f952144b7f"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0ec124d3e319f4f2778b755b28cc1173eb67da350d3c94c51e2dadb0f1c4b585"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f887d0ed932ecdf5e7e6715963d9bd733e7b97f46408b67af8a8ae24e44523cd"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.3.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "89529e2d029a2dbbd478154a2ee7cefe9ad0bbd1d1b84aa7ae14f676903a47d7"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.3.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "cc73c21bb15b8bd189d8006145834cfce9bfa46b69db0be5b3ca92b434c180a9"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.3.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "025c76794bb242991f7786c95bb54803890548eb0cb3842f0a4cb029d75a53c2"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.3.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "35441b2dd29835a3e7a0add3b299b09c805abe3bb2a38868b65b1f84f3fb2e84"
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
