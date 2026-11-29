class Pycdc < Formula
  desc "Python bytecode (.pyc/.pyo) decompiler and disassembler (Python 2.0-3.15, CPython/PyPy)"
  homepage "https://github.com/ejfkdev/pycdc"
  version "0.8.3"

  on_macos do
    on_arm do
      url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.3/pycdc-aarch64-macos"
      sha256 "3a0e11eb29b264540519132a97ef9e3d5aa1e7546ed7b4e3cac8c35b4e795593"

      resource "pycdas" do
        url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.3/pycdas-aarch64-macos"
        sha256 "a632c5e824d5748fb2e16e9b45339f2b702d3458a25df269717ba707d4d10be1"
      end
    end
    on_intel do
      url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.3/pycdc-x86_64-macos"
      sha256 "35afb97a9a8ffcfc78d15d3477f31eddd17c7244d7dceb1b5a5bdcc2abf0cd40"

      resource "pycdas" do
        url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.3/pycdas-x86_64-macos"
        sha256 "1df25a85708b06d25a1a822d8d8542187c3ecf77759da5185c9829c42da79239"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.3/pycdc-aarch64-linux"
      sha256 "8c76288f8227cbec4fa2b0a2429eb4c65f1de46b39267280a9e92bff93b6f4dd"

      resource "pycdas" do
        url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.3/pycdas-aarch64-linux"
        sha256 "627fe29b04cdbe51c41f795f7749e66741cf190b2e928e4c976bb7d00d7c98cb"
      end
    end
    on_intel do
      url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.3/pycdc-x86_64-linux"
      sha256 "6c45cc9b871344c0beae9b112317fef499de73c74f9608d6b2f39b46aced31ca"

      resource "pycdas" do
        url "https://github.com/ejfkdev/pycdc/releases/download/v0.8.3/pycdas-x86_64-linux"
        sha256 "05027aa1ba1d9c2cb37063b08373135822585691042ea988286f7a1d1afe275c"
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
