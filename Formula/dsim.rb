class Dsim < Formula
  desc "Use droidsim (android apksim) from coding agents and Android Studio"
  homepage "https://github.com/tajchert/dsim"
  url "https://github.com/tajchert/dsim/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "9c3e346ef32c5a9bc717c02cda4821919af27e616b6010650ef92b8b3e026109"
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
