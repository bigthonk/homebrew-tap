# Written by packaging/homebrew/formula.sh in bigthonk/exograph for v0.2.0. Edits here
# are replaced at the next release.
class Exograph < Formula
  desc "Memory server for AI assistants: Markdown notes in git, served over MCP"
  homepage "https://github.com/bigthonk/exograph"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bigthonk/exograph/releases/download/v0.2.0/exograph-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "bc84c97a5135f7ce79ce3d62b365959378925585377afd13f16278f86a84ef54"
    end
    on_intel do
      url "https://github.com/bigthonk/exograph/releases/download/v0.2.0/exograph-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ebdbdcb649102e2ba778ed89f19f5b0e30ede979d807ece3b9a329c2c1ec0b48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bigthonk/exograph/releases/download/v0.2.0/exograph-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7da833cbf4428f2d775a7babfe6559bb4851dc2469415ce0ed03436907224696"
    end
    on_intel do
      url "https://github.com/bigthonk/exograph/releases/download/v0.2.0/exograph-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "974fba975a29afad9602c57919a2bbd87aadfc5ef4881067138653bc2bb8225e"
    end
  end

  # exograph runs git, which every Homebrew install already has: Homebrew needs it.

  def install
    bin.install "exograph"
    prefix.install "THIRD-PARTY-LICENSES.txt"
  end

  def caveats
    <<~EOS
      Run `exograph init` to make your memory in ~/exograph and connect it to
      Claude Code, Claude Desktop, Cursor and Codex, whichever are installed.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/exograph --version")
    system bin/"exograph", "init", "--root", testpath/"root", "--name", "brew", "--no-clients"
    assert_path_exists testpath/"root/exograph.toml"
  end
end
