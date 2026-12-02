class Foliochest < Formula
  desc "本地运行的加密资料库：网页管理，按 key 向 AI 授权"
  homepage "https://github.com/shenjiecode/foliochest"
  version "0.6.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shenjiecode/foliochest/releases/download/v0.6.10/foliochest-0.6.10-darwin-arm64.tar.gz"
      sha256 "49701891554473e059dee21cde43cfc6503350ea605355ba0f1257c74338055e"
    else
      url "https://github.com/shenjiecode/foliochest/releases/download/v0.6.10/foliochest-0.6.10-darwin-amd64.tar.gz"
      sha256 "1bfcb7d4f0b194276f5577e72d1b65eaa3b1065b26a8f7a0c11c95dcb6f361f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/shenjiecode/foliochest/releases/download/v0.6.10/foliochest-0.6.10-linux-arm64.tar.gz"
      sha256 "e10a8c45b2b0d508a20388396b7c1a07e866e062a86cdc8803e396d5c4b7345a"
    else
      url "https://github.com/shenjiecode/foliochest/releases/download/v0.6.10/foliochest-0.6.10-linux-amd64.tar.gz"
      sha256 "9554bf72e074ea0214ae36aa1d35064db026799eeb48ac812765f2d1a1400fdb"
    end
  end

  def install
    bin.install "foliochest"
    doc.install "LICENSE", "README.txt", "INSTALL.txt", "SHADCN_NOTICE.md"
    doc.install "THIRD_PARTY_LICENSES" if Dir.exist?("THIRD_PARTY_LICENSES")
  end

  service do
    run [opt_bin/"foliochest", "--background"]
    keep_alive false
  end

  test do
    # --help 打印用法后以状态码 0 退出，不启动服务、不写入任何目录。
    system "#{bin}/foliochest", "--help"
  end
end
