# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.9.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.9.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "c8917d11c6e608590cd4182f400790d23a01320ac41dea4ea9903ec2dca97848"
    sha256 cellar: :any_skip_relocation, sonoma: "d915f4823db1b55348cfe872a916b566a7d581bdbaaa3a98256c731283547c24"
    sha256 cellar: :any_skip_relocation, arm64_linux: "81765482df02a43964f806b500bc321b26812cde76fff0923b7b781969ad214f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6352351a8e6ad1b57054620d81d1f0c4b202453dcbe230726ed0a3f805e1a304"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.9.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "124ef0463f71a9376b06939cd7f76f3a478c502d853305a6997fce01853fcbca"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.9.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "c6589bb0ffe300413153aeef7dd421312ef3a4536da9593de15773840745ca71"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.9.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "9f621aa28889c8b9f5c0ffb33bed3e36a542f4e240c344756a3a87611fcfb38d"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.9.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "e645e86b5d55f6dabf5826b4ecbc91db4b4d5d1824ad5f535124f308eca71c0a"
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
