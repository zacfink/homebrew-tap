class Brain < Formula
  desc "Local app over a markdown 'digital brain' for Claude Code"
  homepage "https://github.com/zacfink/brain"
  url "https://github.com/zacfink/brain/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "95b005c0b228ad4e1a55a9d1c28a715487b0fc3d32ffc2dc20279f311a7faff6"
  license "MIT"

  uses_from_macos "python"

  def install
    libexec.install Dir["*"]
    # Upstream defaults the notes folder to the brain folder's parent, which would be the Cellar here.
    (bin/"brain").write <<~SH
      #!/bin/bash
      export BRAIN_NOTES="${BRAIN_NOTES:-$HOME/Notes}"
      exec "#{libexec}/bin/brain" "$@"
    SH
  end

  def caveats
    "Notes live in ~/Notes by default. Set BRAIN_NOTES to use another folder."
  end

  test do
    assert_path_exists libexec/"app/server.py"
    system "python3", "-c", "import ast; ast.parse(open('#{libexec}/app/server.py').read())"
  end
end
