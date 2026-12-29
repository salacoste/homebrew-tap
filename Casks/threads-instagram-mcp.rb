# This file was generated for salacoste/threads-instagram-mcp.
cask "threads-instagram-mcp" do
  version "1.0.3"

  on_macos do
    on_intel do
      url "https://github.com/salacoste/threads-instagram-mcp/releases/download/v#{version}/threads-instagram-mcp_darwin_amd64.tar.gz",
          verified: "github.com/salacoste/threads-instagram-mcp/"
      sha256 "e7c9e08f4783fde80c32feae11163b403673ced9a6b82bd84852e229ea800a72"
    end
    on_arm do
      url "https://github.com/salacoste/threads-instagram-mcp/releases/download/v#{version}/threads-instagram-mcp_darwin_arm64.tar.gz",
          verified: "github.com/salacoste/threads-instagram-mcp/"
      sha256 "9c7a7699c721e974315091009c004799e698637766861c475cf76bf26827d2ee"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/salacoste/threads-instagram-mcp/releases/download/v#{version}/threads-instagram-mcp_linux_amd64.tar.gz",
          verified: "github.com/salacoste/threads-instagram-mcp/"
      sha256 "0ebb07d7b61ccabdd71248337ffc33f25b71f832e6836ba729c1d1f8a20ec4e2"
    end
    on_arm do
      url "https://github.com/salacoste/threads-instagram-mcp/releases/download/v#{version}/threads-instagram-mcp_linux_arm64.tar.gz",
          verified: "github.com/salacoste/threads-instagram-mcp/"
      sha256 "4842cf27c2475b3dc7d09dc0ea8354fe50657e90004093946a23a4c28997b256"
    end
  end

  name "threads-instagram-mcp"
  desc "Local-first MCP server for Meta Threads and Instagram APIs"
  homepage "https://github.com/salacoste/threads-instagram-mcp"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "threads-instagram-mcp"

  postflight do
    if OS.mac? && File.exist?("/usr/bin/xattr")
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/threads-instagram-mcp"]
    end
  end

  caveats <<~EOS
    Verify your local setup with:
      threads-instagram-mcp doctor --check=all
  EOS
end
