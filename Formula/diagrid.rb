# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.7.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.7.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "11441adbd5be44c2267722da5711aa13a08cdca105915e70f90e167af6b8fd4e"
    sha256 cellar: :any_skip_relocation, sonoma: "31dca41e8f33c4be014ceb5b35d964e53db5085a3075d8456237aecc01fb343d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0c918612fa1f174c9b9cec610d04be05e1d80aecd0451ac9868d1bc4d1245993"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b00df2234678c14197356091724d28734a8a1a308cc8e73ef9eabfb023eaca47"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.7.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "16915d63e9cb37a5a080bdb06fc2d3e3053a5c4a6adc12f073a3137afbd45452"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.7.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "511874cf487d5bf5442a80317c3dc9d5d0d1b4878108b3fa53c1c9f9e419dea6"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.7.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "d52b8c95bc01f4e9b33e97db6aa0e377695501952b99501a3c7637dd0733aa20"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.7.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "2d537b99d306e92f6ab9591ad743b501089f47e47df64ce086fa3f3efa827ca6"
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
