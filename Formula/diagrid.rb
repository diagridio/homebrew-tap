# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.145.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.145.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "996b8f2336a3766be3dd4d6b25367e2f4c3d973d80757f046600190a40f10ea4"
    sha256 cellar: :any_skip_relocation, sonoma: "973d541dea8a02f5b83bd4b4fa79e6187440a82d99b94ed0ff7ebc3c65d63039"
    sha256 cellar: :any_skip_relocation, arm64_linux: "f295342e95e286d7e5ac7a0e350ca64c2ebe8ef9275c441ccf69ebf4e72c6162"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "200d052dc0d34e6c3a2b56006672c039e75ebafc30c86f882266853204a19c8f"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.145.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "78bb2a5eb0a33053b0c46caa517057836a82114845140ef44166d5b9781e9a2c"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.145.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "64ff011ec27144cc73b763849b733e2033de24e619d052b237dad0d68a593b0f"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.145.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "e68409114d64aebdc2508f51bf03c96ee6d74904c564154883e450944de23923"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.145.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "1d0f9ce75f3a998631af2ca9edd619f8756d2f542d8e50679447bbd83d889fe6"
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
