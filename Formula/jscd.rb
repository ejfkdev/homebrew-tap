class Jscd < Formula
  desc "JavaScript .jsc (V8 code cache) decompiler written in Rust (Node 8.0-26.10, V8 5.8-14.6)"
  homepage "https://github.com/ejfkdev/jscd"
  version "0.3.5"

  on_macos do
    on_arm do
      url "https://github.com/ejfkdev/jscd/releases/download/v0.3.5/jscd-v0.3.5-macos-arm64"
      sha256 "908c8528ea193a61793dba25709346cb4225764753e1ec7d37872b94c1ce3a01"
    end
    on_intel do
      url "https://github.com/ejfkdev/jscd/releases/download/v0.3.5/jscd-v0.3.5-macos-amd64"
      sha256 "b71ba94b63b7f7bdb6240c1aa56eb4138b64f7f8477328a94855eedd6dbd3de4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ejfkdev/jscd/releases/download/v0.3.5/jscd-v0.3.5-linux-arm64"
      sha256 "3fe5ae33a5ee3b4fb9e35d50f0758c4509f7959e6704befc08f130593169496c"
    end
    on_intel do
      url "https://github.com/ejfkdev/jscd/releases/download/v0.3.5/jscd-v0.3.5-linux-amd64"
      sha256 "58797310caa19d4f516b95fc87d5fb3136fc212e96fe4750d5be77f901372c39"
    end
  end

  def install
    bin.install Dir["jscd-*"].first => "jscd"
  end

  test do
    system "#{bin}/jscd", "--help"
  end
end
