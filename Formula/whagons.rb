class Whagons < Formula
  desc "Unified Whagons CLI and MCP server for people and AI agents"
  homepage "https://docs.staging.whagons.com/docs/cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Whagons-International/whagons-cli/releases/download/v0.2.0/whagons-darwin-arm64.tar.gz"
      sha256 "974d93514c974f1858d2c19a11fb4fe6d17b54b89588fa2d44e7d276603e4477"
    else
      url "https://github.com/Whagons-International/whagons-cli/releases/download/v0.2.0/whagons-darwin-x86_64.tar.gz"
      sha256 "87447c07d1bfa3624ae87958f6e7f5ab5b876735bbe7ff35d920e7b8eb553204"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Whagons-International/whagons-cli/releases/download/v0.2.0/whagons-linux-arm64.tar.gz"
      sha256 "5262172086d6612af82329f4bf9a728f453ad22e405b9d27f16d8007b4db8901"
    else
      url "https://github.com/Whagons-International/whagons-cli/releases/download/v0.2.0/whagons-linux-x86_64.tar.gz"
      sha256 "28360a4d42072af711aa4d4470bcc015e7c423b449bb2d187c1babb471b5dc58"
    end
  end

  def install
    bin.install "whagons"
    bin.install_symlink "whagons" => "whagons-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whagons --version")
  end
end
