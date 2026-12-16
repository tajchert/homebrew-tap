class Asim < Formula
  desc "Use apksim (android apksim) from coding agents and Android Studio"
  homepage "https://github.com/tajchert/asim"
  url "https://github.com/tajchert/asim/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "a1d6fffb461514e64256a4dc607d4c7e31da364ab21b2b9a311a35f820a46033"
  license "MIT"
  head "https://github.com/tajchert/asim.git", branch: "main"

  def install
    bin.install "asim"
    (share/"asim").install Dir["share/asim/*"]
  end

  def caveats
    <<~EOS
      Finish setup (Android Studio External Tools, agent skill and notes; re-run after upgrades):
        asim setup
        asim doctor

      asim needs the Android CLI (`android`) with its apksim pack, and the Android SDK
      (adb, build-tools). It is unofficial and relies on apksim's undocumented control
      socket, so an `android update` can break it.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asim --version")
    (testpath/".claude").mkpath
    ENV["HOME"] = testpath
    system bin/"asim", "setup", "--agents"
    assert_path_exists testpath/".claude/skills/asim/SKILL.md"
    assert_match "asim:begin", (testpath/".claude/CLAUDE.md").read
  end
end
