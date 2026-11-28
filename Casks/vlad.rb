cask "vlad" do
  version "0.2.1"
  sha256 "af4008a58f4932059271a29b49643eafe124959275e28990d34eecc93026af0a"

  url "https://github.com/LucasUltremare/homebrew-vlad/releases/download/v#{version}/Vlad-#{version}-arm64-mac.zip"
  name "Vlad"
  desc "Assistente pessoal com memória e voz"
  homepage "https://vlad.ultremare.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # O próprio app se atualiza (baixa o zip da Release, confere o sha512 e troca o .app ao abrir/fechar).
  # Sem isto o `brew upgrade` brigaria com ele reinstalando por cima; com isto o brew só mexe com --greedy.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Vlad.app"

  # O app é assinado com um certificado próprio (sem conta Apple). Com a quarentena o Gatekeeper bloqueia na
  # abertura e manda pra Ajustes > Privacidade. Tirar o atributo aqui faz o `brew install` bastar.
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Vlad.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Vlad",
    "~/Library/Caches/com.ultremare.vlad.desktop",
    "~/Library/Preferences/com.ultremare.vlad.desktop.plist",
    "~/Library/Saved Application State/com.ultremare.vlad.desktop.savedState",
  ]
end
