# This file was generated for threads-instagram-mcp-enrichment-byok v1.0.1.
cask "threads-instagram-mcp-enrichment-byok" do
  version "1.0.1"

  on_macos do
    on_arm do
      sha256 "a9f7438cda8abb71560e97f171b4dd6df97617ae296031f0ed0598e75f790c83"
      url "https://github.com/salacoste/threads-instagram-mcp-enrichment-byok/releases/download/v#{version}/threads-instagram-mcp-enrichment-byok_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "20fa9dcf327b1c0a31a8e49231be02209bb5e6a39a4bc649604aff6a60cce093"
      url "https://github.com/salacoste/threads-instagram-mcp-enrichment-byok/releases/download/v#{version}/threads-instagram-mcp-enrichment-byok_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "4e2f9536072bf7bd8dfdeb148d468117719c1af1d9a596ad316e89bdc9c3c315"
      url "https://github.com/salacoste/threads-instagram-mcp-enrichment-byok/releases/download/v#{version}/threads-instagram-mcp-enrichment-byok_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "a2d9a16aa8db629df8ea0007fd9ac4bb032900390b967fdd299e77224f1a7766"
      url "https://github.com/salacoste/threads-instagram-mcp-enrichment-byok/releases/download/v#{version}/threads-instagram-mcp-enrichment-byok_linux_amd64.tar.gz"
    end
  end

  name "threads-instagram-mcp-enrichment-byok"
  desc "Out-of-core BYOK enrichment sidecar (/v1 HTTP + standalone MCP) for threads-instagram-mcp"
  homepage "https://github.com/salacoste/threads-instagram-mcp-enrichment-byok"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "threads-instagram-mcp-enrichment-byok"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/threads-instagram-mcp-enrichment-byok"]
    end
  end

  zap :not_required
end
