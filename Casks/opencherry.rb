cask "opencherry" do
  version "0.0.1"

  on_arm do
    sha256 "d9308192424fa3e509156e75f339f4e6c1b5639497573930b99c701a9f52de4f"
    url "https://github.com/4nrry/opencherry/releases/download/v#{version}/opencherry_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "5bf71b3e9a8479b46fd5c374d385bb7ef1d6646321b1d3ab4a8657fa23504169"
    url "https://github.com/4nrry/opencherry/releases/download/v#{version}/opencherry_#{version}_x64.dmg"
  end

  name "OpenCherry"
  desc "Multi-repo x multi-agent control tower for AI coding agents"
  homepage "https://github.com/4nrry/opencherry"

  app "opencherry.app"

  caveats <<~EOS
    OpenCherry is not signed or notarized. On first launch, macOS Gatekeeper may
    block it. If that happens, clear the quarantine attribute and reopen:

      xattr -dr com.apple.quarantine "#{appdir}/opencherry.app"

    or right-click the app in Finder and choose "Open".
  EOS
end
