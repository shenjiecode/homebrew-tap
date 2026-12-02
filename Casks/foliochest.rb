cask "foliochest" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.10"
  sha256 arm: "8831b33fb7a05ad97db5575ebad78d3554aa8ea738d6f83d118767f02ac2ac95",
         intel: "260db8874121c0e8a9a03ffb258b9636c98e33d4bf6d2de8b4fcf07de8292fa5"

  url "https://github.com/shenjiecode/foliochest/releases/download/v#{version}/foliochest-#{version}-darwin-#{arch}.dmg"
  name "FolioChest"
  desc "本地运行的加密资料库：网页管理，按 key 向 AI 授权"
  homepage "https://github.com/shenjiecode/foliochest"

  app "FolioChest.app"
  binary "#{appdir}/FolioChest.app/Contents/MacOS/foliochest"

  caveats <<~EOS
    安装包当前未做代码签名，如被 Gatekeeper 拦截，可在终端执行：

      xattr -dr com.apple.quarantine "/Applications/FolioChest.app"
  EOS
end
