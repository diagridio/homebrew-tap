# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.6.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.6.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "b760a0caac52dc62de7fa2c5c18d83ec2ec682b2b6a598067c39f428d392088a"
    sha256 cellar: :any_skip_relocation, sonoma: "0156b5f860510b47dffffd58df61cdd9312baf439af2488f72183848dce35f01"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0ab14c1b97a4903c2af19d6552c6dc4e99a331dd23598b63b698ae35bb581644"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4002beee1f81d1569c6049fe10dde5b6d388c3c45e1ce26e61ad8e9f0dde6f9f"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.6.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "8dbfcebe028c9311c2c1b154c2b9acd1928342f7a25efd9735a017dbb2b1c3df"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.6.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "3fba0fd34dfa78b5a12c41f6ab4678aa0be6927f354e073d1330875d0c873184"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.6.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "9390c7206a769e7610f8033b4e901bd5941582685ce13f7090270a8ab3e116d0"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.6.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "54a55e2b94a2112e931735a25db27cc59a9e1cdb94e4bb3c417fced344c8c2dd"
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
