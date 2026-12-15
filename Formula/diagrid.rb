# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.1.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "064d01ee1e8f95bd55c552255a113ed32364a54c8198ee09f928c98dc71f4d56"
    sha256 cellar: :any_skip_relocation, sonoma: "cee50eb80f165969b6623ed6e18447694dde6e959767c42d186684e967576a88"
    sha256 cellar: :any_skip_relocation, arm64_linux: "e77fbd6381f8c40c03c65396b41430e05c2f191d5a8fbb4146c74026d322ea56"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9724a471654bf9390cca2ac26b191b5dde087f742e2e6b3307bb69e3fd705241"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.1.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "be4d9d3c76ae48b49d3c5e14d916a82f07ba20f0f3b426e5ea415a218281bbc0"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.1.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "75294f25c45af169868708c4d18a27019922087dbe0da7cbe2e01d8ca8264fd0"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.1.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "5757a2244aa5650a44c3b72fff059c07d616f695189e47ea787930011a244386"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.1.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "761e93ac91e4a635993e21b8d2f5b8eee1e0a69cda94e7a08a7a1ac6080551cf"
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
