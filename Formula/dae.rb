class Dae < Formula
  desc "Dart AOT snapshot export for reverse engineering (IDA / radare2 / Frida) with a pseudocode decompiler"
  homepage "https://github.com/ejfkdev/dae"
  version "0.1.18"

  on_macos do
    on_arm do
      url "https://github.com/ejfkdev/dae/releases/download/v0.1.18/dae-macOS-arm64"
      sha256 "e64bb80cc98fa43fb1eed81703588118d5d33de4011fd31d2653c275b54ef426"
    end
    on_intel do
      url "https://github.com/ejfkdev/dae/releases/download/v0.1.18/dae-macOS-x64"
      sha256 "c21a4665314ab2b767b06733ad2a86bc8617f4480aa3c22808010e6c202a8187"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ejfkdev/dae/releases/download/v0.1.18/dae-Linux-arm64"
      sha256 "35cc3cdffbccff25797b5ac58ec481efb0228236429c7020fbaee50270b6362c"
    end
    on_intel do
      url "https://github.com/ejfkdev/dae/releases/download/v0.1.18/dae-Linux-x64"
      sha256 "9bac56d82d4cdd4cccbb3f077643d580a146299fe3db28feb5e1aa837e2dcae3"
    end
  end

  def install
    bin.install Dir["dae-*"].first => "dae"
  end

  test do
    system "#{bin}/dae", "--help"
  end
end
