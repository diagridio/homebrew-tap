# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.10.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.10.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8ac896e72778713854ae3d9db798aae02b1bb1aa615d4eb066f7ebce42b64489"
    sha256 cellar: :any_skip_relocation, sonoma: "e8fb780ed39d699a3a027584a9864b5d44dd67a8856de6bb6c6b4c10d46b7d37"
    sha256 cellar: :any_skip_relocation, arm64_linux: "62b1f0ab806e8bc305db437dfd87678da4d166c06f1dd96d86cb7fb5b7f737e6"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "42cdd8bef7870354a2a31d38f367486b9bec9f2799612b318c3a3cd32a44ca87"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.10.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "0e9897be76586b706102b48e170da9fd4f34c461e6da065a764503669b0bc657"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.10.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "dad4eee827016a614b0593ec9ebb0e261dc12accc068a173baf39e41ab500801"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.10.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "d44d7946d6ee3213888b290f68c4d20891892ae9a4876ef7c2c9fa3de89e364a"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.10.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "66c17995c430a1636b84063d92b8822e69b84dd0d4c9ccf30c0d28b6631adb91"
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
