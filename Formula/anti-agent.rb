class AntiAgent < Formula
  desc "AI agent security tool - protect your system from risky AI agent commands"
  homepage "https://github.com/ErdemCanK/Anti-Agent"
  version "0.1.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/ErdemCanK/Anti-Agent/releases/download/v0.1.0/anti-agent-macos-amd64.tar.gz"
    sha256 "60bc1fb4f32a16da8f45076ec05342128cbda058a6b16b07238a267f0125ccf7"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://github.com/ErdemCanK/Anti-Agent/releases/download/v0.1.0/anti-agent-macos-arm64.tar.gz"
    sha256 "1caf46a90b4dc44d1f87a8bed9386b4fc85e3af46cadc857505d9f43e6542c8e"
  elsif OS.linux?
    url "https://github.com/ErdemCanK/Anti-Agent/releases/download/v0.1.0/anti-agent-linux-amd64.tar.gz"
    sha256 "78a2475249ea1f6843df8c28589beb4158b52f16f2b3a665cb9d148b3c0a4b20"
  end

  head "https://github.com/ErdemCanK/Anti-Agent.git", branch: "master"

  head do
    depends_on "rust" => :build
  end

  def install
    if build.head?
      system "cargo", "build", "--release"
      bin.install "target/release/anti-agent"
    else
      bin.install "anti-agent"
    end
  end

  def caveats
    <<~EOS
      To get started, run the setup wizard:
        anti-agent setup

      Then start the guardian:
        anti-agent guard start

      You may need to restart your shell for the hook to take effect.
    EOS
  end

  test do
    system "#{bin}/anti-agent", "--version"
  end
end
