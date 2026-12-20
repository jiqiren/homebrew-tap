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
