# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.0.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.0.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8523529540c866d51ed829a534fab5728b01e8bb422f2d8c5159356935c6607d"
    sha256 cellar: :any_skip_relocation, sonoma: "9e84053dcf1c495dcdac3a238fa0f8b616d8b460a4e96c6edb0581ed1a087d36"
    sha256 cellar: :any_skip_relocation, arm64_linux: "7f6b872e01422bf9c4fcb5a6032b398a4c6ada6b2825b7a1a5949893facb9d2a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8cb076df2a31b0fb189db6133297ede12611c0d3e42b32dcd5ea7184c8347348"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.0.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "a9a251e8d7c198e66f66e07f7082fdf107ef1123c5cfacb8548981521666d2e2"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.0.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "b32133fc2013b29e8f393e6b505d8a45547c68a4eb9f7c05ad87f1b7373ab0e4"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.0.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "e6d8275e1f32f014093143845a40b4bd080d1db6e7911fe5693138aa123e36fc"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.0.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "1188c48edeeb04cadf1e643a543ee385a3bbb5fe60e55e640ae87fbe9cfca3fb"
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
