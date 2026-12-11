class Dns < Formula
  desc "Multi-server DNS query CLI (concurrent, all record types, DoT/DoH/DoQ/HTTPDNS)"
  homepage "https://github.com/ejfkdev/dns"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/ejfkdev/dns/releases/download/v0.4.0/dns-0.4.0-aarch64-apple-darwin"
      sha256 "17c47a22da6e5dfb6fb87678ff9eca63df87586443ef6fdae2e66df06dd0c298"
    end
    on_intel do
      url "https://github.com/ejfkdev/dns/releases/download/v0.4.0/dns-0.4.0-x86_64-apple-darwin"
      sha256 "21496de62470ab5111b6febbe8c7fba406693db46d82aa7fca183d02ecdb1fc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ejfkdev/dns/releases/download/v0.4.0/dns-0.4.0-aarch64-unknown-linux-gnu"
      sha256 "55a3a586f11cad77e5d86e6eea4c89163ec69673529dee978a7ad6eb57044253"
    end
    on_intel do
      url "https://github.com/ejfkdev/dns/releases/download/v0.4.0/dns-0.4.0-x86_64-unknown-linux-gnu"
      sha256 "c97d3a6650e9ea243da6aa5cd1b4060c4d20af55e0148a078c03b27c67ff3db6"
    end
  end

  def install
    bin.install Dir["dns-*"].first => "dns"
  end

  test do
    system "#{bin}/dns", "--help"
  end
end
