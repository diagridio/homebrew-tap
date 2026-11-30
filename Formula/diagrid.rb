# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.143.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.143.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "bd0a94f269cdc7e7a47b2ebec6563d0c14822f75b3455399420252cad5524ab3"
    sha256 cellar: :any_skip_relocation, sonoma: "d66627ab8ecbeaf05220b8e5f29f5558763a29cb79479694ec2de3958c25a014"
    sha256 cellar: :any_skip_relocation, arm64_linux: "ed5aa0ba969de37631aae79e23ba90761beef3a556e5da250e99dc15281f3165"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "070d2c6d5fe768eceadeb9874336e1746b8f6c237c91a36f272a8e4d1db93d38"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.143.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "7e70501800df95bd202361fa26fa1f80b731dc70adc2f3784ac28ff53d77a841"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.143.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "84b276cab75f7b46e296a369404ff44f5c5aa785741ad343ea5602230d5e1594"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.143.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "f67dc073848cb4740b9a652f6b185912fe68b47de1a0ea13270d7e9e2aa0ea55"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.143.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "bc820896a157eb11c94872bd04fd5063d0b150586c84b0d2fe4121876f15b98e"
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
