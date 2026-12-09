class Whagons < Formula
  desc "Unified Whagons CLI and MCP server for people and AI agents"
  homepage "https://docs.staging.whagons.com/docs/cli"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Whagons-International/whagons-cli/releases/download/v0.2.1/whagons-darwin-arm64.tar.gz"
      sha256 "39d86911a23bbfd7c4bf27e862e49f00eb614d0509fa97e6cf09540c7671c34d"
    else
      url "https://github.com/Whagons-International/whagons-cli/releases/download/v0.2.1/whagons-darwin-x86_64.tar.gz"
      sha256 "65cb0b06aa4246e5afad83ab0e797b23ff00ef67d94d34333b4bc43004300c95"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Whagons-International/whagons-cli/releases/download/v0.2.1/whagons-linux-arm64.tar.gz"
      sha256 "1a52c22f1ff8cf5a26c7e9c6f790d6d704e5b5e92929c737a8f7d1c92f3979ad"
    else
      url "https://github.com/Whagons-International/whagons-cli/releases/download/v0.2.1/whagons-linux-x86_64.tar.gz"
      sha256 "24c7c44fd0cdde1b720d282c4ea0a3edb61eae8e04a4c48dfef54e996738a00e"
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
