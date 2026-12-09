# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.151.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.151.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "a5def716e0cafe5474d294631fe1286bb59ddb33bf5d4d5828c8aeb1b1535dae"
    sha256 cellar: :any_skip_relocation, sonoma: "b3d09508bf93e98361fe79b7353717699c9cf4891fad4fabf9e2524f49da9a6f"
    sha256 cellar: :any_skip_relocation, arm64_linux: "ef4c0a475786c888605f052fa09b37b74b07bc6210d57b881ac6916f37304249"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e5d4079f3c31aa5270f0bef1ea31f639b68d5328e352a10820d86a6be0ff02aa"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.151.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "c832e62ef6ee08d4dd9424037dc2b7f0c998bebcf5c681ca38fc87717d3a4431"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.151.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "a2a2249c7c9f5e31c1896f0903d5332e538f9b1c445893f0bf428e957dfcb58c"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.151.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "9f897e70054d2e4f52336cc8b5555a7cf971ff8db74f7b5a7ebc673978a81434"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.151.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "58bc427225a7e1110cc7850e2d2efa20ee1cc5b1da8f3d1b1a0f0791ee337fb0"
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
