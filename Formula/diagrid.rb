# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "1.146.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v1.146.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "f717f92c1f9e6f60f62a5b24fff53ae30199188b6f504e2fe45097c28c1890fb"
    sha256 cellar: :any_skip_relocation, sonoma: "c20457bbaec438d6e714df812fd37b230cfdd14cfee8d30d9f8c09ad2eb9339e"
    sha256 cellar: :any_skip_relocation, arm64_linux: "3a6257263dd250be168bfeb4a374580193081c937ed79675d05d58a0a2596d65"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d6f525b24be149091109c0501d29ef78cfe6290ec9c0b5ebf8ae7ba72e23bac9"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.146.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "69127eb1bda3937fb1d839048f406aeb074990e09e424715afc31aabb33c068e"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.146.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "2175e715dbb62da9ca7e7a10e9e7efa04d9dea39da2be08e1e9cbe46b261f1c3"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v1.146.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "6b6ed280f7f865d9956072f9af4bbf0bfe48d2bb0b4b50740f7662c6fc9ee749"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v1.146.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "d2a90a58bb829ba350795bdb900262b053d67f2b47e0a027d5b356dc5fc98c25"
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
