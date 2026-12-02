class Loomd < Formula
  desc "Rust TUI, headless CLI, and ACP proxy for native AI coding agents"
  homepage "https://github.com/wbunting/loomd"
  url "https://github.com/wbunting/loomd/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "647f4d473c8d3fb28329c67aaafd0741afafba39918ce0f4b112e3404425f8d8"
  license "GPL-3.0-or-later"
  head "https://github.com/wbunting/loomd.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/loomd-cli")
    doc.install "config.example.toml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomd --version")
    assert_match "[defaults]", shell_output("#{bin}/loomd init --stdout")
  end
end
