# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.150.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.150.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "ac4c3e4c93b42a3eb6d9bff79a74b61d41bfcc9fdbae0c9c8a43b0a1fa4cfa02"
    sha256 cellar: :any_skip_relocation, sonoma: "4baf31375f33f13d532bf4a193de5c2cfe3cb4f26e9eac07bb868d0a04469198"
    sha256 cellar: :any_skip_relocation, arm64_linux: "921dbdbb1bfb3abddeef9a94958fffd1eddd2c3db38e51e5c1828da432fdebf8"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "51a691d46c721284bc593e1b408098e6e4655dd8f0487d7113082815978a643a"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.150.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "0db722e762a6173f69f22e8745e23d290e7eb6d9e1172d4a2af78b6634ca6070"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.150.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "8ae08914d94873f7ea70f14c4855c0d3baa3f81279f9ba5ed7a6783874d53a3f"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.150.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "92cd26211223c9596471b025027d2b65599a23e5a7bbe7a2464f034df10a9907"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.150.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "03442adabcb8b269f17623ae54dbc6bcd58330128ed4147e1747c5fc126d095b"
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
