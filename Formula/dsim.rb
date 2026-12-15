class Dsim < Formula
  desc "Use droidsim (android apksim) from coding agents and Android Studio"
  homepage "https://github.com/tajchert/dsim"
  url "https://github.com/tajchert/dsim/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "5afd87f3dcdb79efaf1adc225c54d2b256e6676c85ced897ca695f8a124909dc"
  license "MIT"
  head "https://github.com/tajchert/dsim.git", branch: "main"

  def install
    bin.install "dsim"
    (share/"dsim").install Dir["share/dsim/*"]
  end

  def caveats
    <<~EOS
      Finish setup (Android Studio External Tools, agent skill and notes; re-run after upgrades):
        dsim setup
        dsim doctor

      dsim needs the Android CLI (`android`) with its apksim pack, and the Android SDK
      (adb, build-tools). It is unofficial and relies on droidsim's undocumented control
      socket, so an `android update` can break it.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dsim --version")
    (testpath/".claude").mkpath
    ENV["HOME"] = testpath
    system bin/"dsim", "setup", "--agents"
    assert_path_exists testpath/".claude/skills/dsim/SKILL.md"
    assert_match "dsim:begin", (testpath/".claude/CLAUDE.md").read
  end
end
