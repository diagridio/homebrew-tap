# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.8.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.8.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8ef7b0b76c1f8e27fc31d142eaf6b6516859e7b917ee87fab2c0677484fef755"
    sha256 cellar: :any_skip_relocation, sonoma: "e568bda2382321e065851903325f96e7af1db88bf56ff0e102ef81aaf31c13e4"
    sha256 cellar: :any_skip_relocation, arm64_linux: "60eabff4604c76aebcba50234a95762dd49909719bdaa891a99dd97d01909c78"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6cbf5c0a686f2acbd943a5cc80cfedc58a7adfea91d432b854585dd5c533982d"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.8.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "3e1d47ce815891e2cdddce63f8ff11490d79a377f22514bf1f52290f64ce8d49"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.8.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "277c1c43bf93ea6f8121becaa3e14e98883c74e1cb939eb2e25dddd6ad3b972d"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.8.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "a0f66dc5de44179807a6d74974ac1d8742af4550952facf8a8200c6b755720a7"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.8.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "6523a49d537b49871e5f1750ba6eb20040e14973d8f1f7c82733aab26aa35430"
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
