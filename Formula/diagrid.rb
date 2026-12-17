# Rendered by tools/cli/packaging/build.sh in diagridio/cloudgrid on every
# Diagrid CLI release. Do not edit by hand: the next release overwrites it.
class Diagrid < Formula
  desc "Command-line interface for Diagrid Catalyst and Conductor"
  homepage "https://www.diagrid.io"
  version "2.5.0"

  bottle do
    root_url "https://github.com/diagridio/homebrew-tap/releases/download/v2.5.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "bd2134a571c184bcc3917ec475e2479452b3616fd260bf5f7c3936c0b8b7d6a0"
    sha256 cellar: :any_skip_relocation, sonoma: "dbc5dc5878b212c4dec0fb3e6c0fb7e20c0aa0d9a34d033ba03227a5b69366f0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "50d336227a8ad0f704282d0c851312d9c69b1bd0f607212814cfd21e25948105"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cc205bfcf517b8ef00923e8f3283464adfa17b80c1a075aecf980f4f800cebc9"
  end

  on_macos do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.5.0/diagrid/diagrid_darwin_arm64/diagrid_darwin_arm64.tar.gz"
      sha256 "a6bc0799ac4c71e3998631250b2b1371a802e4ad4c46aa5ed18893a36a2afed6"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.5.0/diagrid/diagrid_darwin_amd64/diagrid_darwin_amd64.tar.gz"
      sha256 "c911cf36bada2c871116828f68a9e1636257fd7f9987c69ee7d85c1c6b7e94a7"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.diagrid.io/cli/v2.5.0/diagrid/diagrid_linux_arm64/diagrid_linux_arm64.tar.gz"
      sha256 "af5d97b5e6fcccb74d0e84e2827d56b9462dddfa403dc5e3181ed1c0566bb707"
    end
    on_intel do
      url "https://downloads.diagrid.io/cli/v2.5.0/diagrid/diagrid_linux_amd64/diagrid_linux_amd64.tar.gz"
      sha256 "6ba7b88656e906ed1fb2cb7f015f8999824ed6582ed9ec94123776a72b166a46"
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
