class Sloptoot < Formula
  desc "Minimal Zig CLI Mastodon client"
  homepage "https://github.com/jiqiren/sloptoot"
  url "https://github.com/jiqiren/sloptoot/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "5707afc7277bb50a4b7315a83d070f8bd9bdb698e2540ffbbcab4c6ec1c386e7"
  license "BSD-3-Clause"
  head "https://github.com/jiqiren/sloptoot.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/jiqiren/homebrew-tap/releases/download/sloptoot-2.0.0"
    sha256 cellar: :any, arm64_tahoe:  "67ffe45446e9efa80c27abe569ae38af23919eed63dc5ee28ac3a5c4b1d3f277"
    sha256 cellar: :any, arm64_linux:  "38ee3fa72476e7c2a2149c7e0b5f3c9a275a1fde0ad5056d466efc80440a53db"
    sha256 cellar: :any, x86_64_linux: "bf3a9744c738bbc59152ca9ece972c5ddbd5ae2866d689f5502c9b42341cda05"
  end

  depends_on "pkgconf" => :build
  depends_on "zig" => :build
  depends_on "sqlite"

  def install
    ENV.prepend_path "PKG_CONFIG_PATH", Utils::Path.formula_opt_lib("sqlite")/"pkgconfig"
    system "zig", "build", *std_zig_args
  end

  test do
    assert_match "sloptoot #{version}", shell_output("#{bin}/sloptoot version")
  end
end
