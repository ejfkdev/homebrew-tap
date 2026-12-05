class Jscd < Formula
  desc "JavaScript .jsc (V8 code cache) decompiler written in Rust (Node 8.0-26.10, V8 5.8-14.6)"
  homepage "https://github.com/ejfkdev/jscd"
  version "0.3.4"

  on_macos do
    on_arm do
      url "https://github.com/ejfkdev/jscd/releases/download/v0.3.4/jscd-v0.3.4-macos-arm64"
      sha256 "eb30f65defe0f29b6a95e3e721d076bc9bb1c935e0630bffaae4631a19804d56"
    end
    on_intel do
      url "https://github.com/ejfkdev/jscd/releases/download/v0.3.4/jscd-v0.3.4-macos-amd64"
      sha256 "36516a7956f9e9df73ca3c3a889e2f6cc9976a24d0e26eacf7b16e5948839194"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ejfkdev/jscd/releases/download/v0.3.4/jscd-v0.3.4-linux-arm64"
      sha256 "0af8453353d174b2050e379a2d12ced5d738b62792fc9cfbc39f066d07af501f"
    end
    on_intel do
      url "https://github.com/ejfkdev/jscd/releases/download/v0.3.4/jscd-v0.3.4-linux-amd64"
      sha256 "3ad834e016c6887da0025561cd5b3193f07712bc5a314e1030b15dc6df449da3"
    end
  end

  def install
    bin.install Dir["jscd-*"].first => "jscd"
  end

  test do
    system "#{bin}/jscd", "--help"
  end
end
