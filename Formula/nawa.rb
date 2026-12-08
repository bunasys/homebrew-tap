class Nawa < Formula
  desc "Small agent harness: agent loop, AI gateway, MCP tools and ACP server"
  homepage "https://github.com/bunasys/nawa"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/bunasys/nawa/releases/download/v0.9.0/nawa-0.9.0-macos-arm64.tar.gz"
      sha256 "54376af768e64cee4448a7811d365613afb4bedc9d3d7ecf59353a0766938df2"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/bunasys/nawa/releases/download/v0.9.0/nawa-0.9.0-linux-amd64.tar.gz"
      sha256 "9f0ef0ff640d9e53faafeb9fbd4294e8756b9c2da8320f2ff3f166f22ce186c7"
    end
  end

  def install
    bin.install "nawa"
  end

  test do
    assert_match "nawa #{version}", shell_output("#{bin}/nawa --version")
  end
end
