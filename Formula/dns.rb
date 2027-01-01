class Dns < Formula
  desc "Multi-server DNS query CLI (concurrent, all record types, DoT/DoH/DoQ/HTTPDNS)"
  homepage "https://github.com/ejfkdev/dns"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/ejfkdev/dns/releases/download/v0.5.0/dns-0.5.0-aarch64-apple-darwin"
      sha256 "37800a87811ce8265af072bffc846e26e52faf5a484c1881edf7b100e84c2961"
    end
    on_intel do
      url "https://github.com/ejfkdev/dns/releases/download/v0.5.0/dns-0.5.0-x86_64-apple-darwin"
      sha256 "5a4d56ecf83daa2e4bf20130e1371b1d8996a36f6f1da5edf8ac3f981379e760"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ejfkdev/dns/releases/download/v0.5.0/dns-0.5.0-aarch64-unknown-linux-gnu"
      sha256 "9fbd2e6ea66f92ba3199d2f1fd90f9165943a65e76dc1928fae706291884bc9d"
    end
    on_intel do
      url "https://github.com/ejfkdev/dns/releases/download/v0.5.0/dns-0.5.0-x86_64-unknown-linux-gnu"
      sha256 "38589749edb7b2bac286fc6c25d776382fdc23bf2f1772b25098373725f3b360"
    end
  end

  def install
    bin.install Dir["dns-*"].first => "dns"
  end

  test do
    system "#{bin}/dns", "--help"
  end
end
