# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.147.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.147.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "4794bd59ca569fd94a7d35144c9004422b93a3ca0423ba02afe8493674ee1120"
    sha256 cellar: :any_skip_relocation, sonoma: "437b2696450ef743ac9a4190f7fb19aedcbd9dbb7c5882e5a5681cfff2ed55e8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "ea5dacf572fb02d316e2df6a87585672b97fbc4f4b94a4a39d75be2728f7932b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "000075f947a143d41f1b3fdb78017a49b4f3434c610ed1a623f74d207f95b330"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.147.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "afe504551d65bc60950aa3df46efbce730c4acb524938aaac2b08c23ef309e23"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.147.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "90e9160fb7072b5363796c2b15010a64c2d9e6b858e3cedf5590f2f406b74e48"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.147.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "3c599516a6ebe29a419bc63b5165e16e32c7992df1133304c5519144d4d7db1e"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.147.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "8e2590e6311d3e5b3b3f10b2391c7bb48df53d2e0afa2c4c13d13f97076b0423"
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
