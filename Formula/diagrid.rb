# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.11.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.11.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "c9e011d73084b8d1d580beeeca52b35c03874357165d9a32b6efb06d1cbbe1d3"
    sha256 cellar: :any_skip_relocation, sonoma: "4dbdff82bfe256240e2f83f3af303af045979e2a22c28b300d1749981ad61f94"
    sha256 cellar: :any_skip_relocation, arm64_linux: "e63a56f0daa0d93ea3467ba2291a7fb7dc9d48269aa91e4d7d29dffe0beafa14"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5d5c15a182d9dfa5b1341fd8e33e2e9d1d98475c44e649ff9da6f6f77eb67b90"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.11.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "1a8b597b9d832a24ee85006856f8c5144dc314f299d7f0698405610c69c034e4"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.11.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "2ff2f16606eee5e01d3082f68cead0911088a87c004b182eaab2837442436c2f"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.11.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "36023bbfb4bdd0da20ad0b633c94c7be872d282e3c091191829b56c6e9d6c3c8"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.11.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "2ebcb97d3446d6de4b88488610694282009bbd191994f9fd6229b9493aa04b52"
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
