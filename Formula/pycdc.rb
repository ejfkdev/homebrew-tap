class Pycdc < Formula
  desc "Python bytecode (.pyc/.pyo) decompiler and disassembler (Python 2.0-3.15, CPython/PyPy)"
  homepage "https://github.com/ejfkdev/pycdc"
  version "0.8.4"

  on_macos do
    on_arm do
      url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.4/pycdc-aarch64-macos"
      sha256 "eedfde64edba5e56cd2c65dca58fce7a2edc99e54909ec2dc078fa956b3f71cd"

      resource "pycdas" do
        url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.4/pycdas-aarch64-macos"
        sha256 "b5b199be298ed381e18905f01754a43ae666001621cb04c777c619359f76bd57"
      end
    end
    on_intel do
      url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.4/pycdc-x86_64-macos"
      sha256 "8fee3f1af98ee63cd9de005fe1eec1073faf0916bde4b3ddd34a31b0d63fec70"

      resource "pycdas" do
        url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.4/pycdas-x86_64-macos"
        sha256 "fa28f722c6f6edee71154192efe44a1332de52b4fed394efeaa0db44c8e933ed"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.4/pycdc-aarch64-linux"
      sha256 "5d0f44660b0c08568de50f1230638ab8691b4eab45b9ef7f0123550b39ba4a57"

      resource "pycdas" do
        url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.4/pycdas-aarch64-linux"
        sha256 "6c20194d8274a42a62b16e117111675dda0ba83f23559d9c3eff2bfc63b25fa7"
      end
    end
    on_intel do
      url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.4/pycdc-x86_64-linux"
      sha256 "7582aa9a3c86baafaf6524c8ee612f5b7869454b2596a55ef1588dd69cdb0941"

      resource "pycdas" do
        url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.4/pycdas-x86_64-linux"
        sha256 "d3c550a52dce401641ce95c9b243f94568ad75bede8e70da1eafd16eee9c9dfb"
      end
    end
  end

  def install
    bin.install Dir["pycdc-*"].first => "pycdc"
    resource("pycdas").stage { bin.install Dir["pycdas-*"].first => "pycdas" }
  end

  test do
    system "#{bin}/pycdc", "--help"
    system "#{bin}/pycdas", "--help"
  end
end
