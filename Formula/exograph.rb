# Written by packaging/homebrew/formula.sh in bigthonk/exograph for v0.1.0. Edits here
# are replaced at the next release.
class Exograph < Formula
  desc "Memory server for AI assistants: Markdown notes in git, served over MCP"
  homepage "https://github.com/bigthonk/exograph"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bigthonk/exograph/releases/download/v0.1.0/exograph-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "1098bc9e50a0a930fcf35e3786a02d07c69dcb6e16c4c81396ccb326263c3de6"
    end
    on_intel do
      url "https://github.com/bigthonk/exograph/releases/download/v0.1.0/exograph-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f01d6f0fd0a94c855cb789bb55043c664baad8064a4391dc0ca71c5c330994b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bigthonk/exograph/releases/download/v0.1.0/exograph-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9f8dff0eeda3a7327efcca5defef4f17df3fd4b5c52e0bbba97a9e30a1ee843e"
    end
    on_intel do
      url "https://github.com/bigthonk/exograph/releases/download/v0.1.0/exograph-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "818dbeb7da3e01b9429b8432844cfff0cabf5f85afd4a42a1b214e3672bdadd0"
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
