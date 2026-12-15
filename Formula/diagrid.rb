# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.2.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "64a756ee4710f3480168b66f472dcbc7512144cef066952f073a968a5f9407d9"
    sha256 cellar: :any_skip_relocation, sonoma: "9f70f066767ca4d286fb9a6e2d09422367b775a1411eeabf630407fff9e4ee4b"
    sha256 cellar: :any_skip_relocation, arm64_linux: "f172f647da1518551fbfa3b00a647f29f7edb462f70bff48f4e93d404568f8fd"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "54f14cabddd9f71044628029431bddc8e1b32a4311261944e858146c1da2efcb"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.2.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "0cf6f3d40688e6da9356fcc4094032d99994a23e75f9d0db85d09c1fc50d75ce"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.2.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "8fa21c41d2318750e3bb88b88a88f78996d327623dc9c4e1844bb58b980f33ca"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.2.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "a9ca16f21852c34755c2219bac5b5c13db26161f214b6cc3c4f552139dd78b1b"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.2.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "96eb7f9d88d8ee231ee239915a18a2de3bf7857b030925c576ec7f7a2f37be70"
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
