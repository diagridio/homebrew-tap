# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.149.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.149.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "5bf441e9643f32f70441d638b05865e8f48e2113c8a5539da6ba81b8c8940cc7"
    sha256 cellar: :any_skip_relocation, sonoma: "e1178f78de018997da26beb6be8fb58bd00a3a4862ff5c41d310857b0a8a183e"
    sha256 cellar: :any_skip_relocation, arm64_linux: "b25f98f958cd7c66c846e470a002d458f0a9b27e1feaaab98e450e3dfe32ce8d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "25003486c82b9ef6bc212355940770cf5060097e9c8a92bb08de78b6e72d75f3"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.149.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "ad4f5589dd606ecb0db6883d4cadc29e1b22e524ca6f813a469b44f51948cd43"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.149.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "066795fc1e3a5cad01bc7bc05b2fb627b5a241655d3c006441d7b28e3001ec79"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.149.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "384ba5d672011f7497c24639a9a3170d6de2e15e5b21279e5d36cf408721b723"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.149.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "bddcfe09bbcfee14a0665e1d3970bfa5b74d9716ff97d8e5aed6227261f69dc8"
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
