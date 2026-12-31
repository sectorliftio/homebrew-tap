class Sectorlift < Formula
  desc "Official read-only SectorLift CLI for AI agents and developers"
  homepage "https://sectorlift.io/developers"
  url "https://github.com/sectorliftio/sectorlift-cli/releases/download/v0.1.0/sectorlift-0.1.0.tgz"
  sha256 "33811b8252eb01927bb506fba87e1bbe9d049eb0bce58a8b4c778ed942d03a73"
  license "MIT"

  depends_on "node"

  def install
    chdir "package" if File.directory?("package") && File.exist?("package/package.json")
    libexec.install Dir["*"]
    chmod 0755, libexec/"bin/sectorlift.js"
    (bin/"sectorlift").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/sectorlift.js" "$@"
    SH
  end

  test do
    assert_equal "0.1.0", shell_output("#{bin}/sectorlift --version").strip
  end
end
