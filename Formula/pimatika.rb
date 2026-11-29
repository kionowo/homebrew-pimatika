class Pimatika < Formula
  desc "Deny-by-default egress judge for AI agents, from a signed permit"
  homepage "https://pimatika.dev"
  version "0.1.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/kionowo/pimatika/releases/download/v#{version}/pimatika-cli-aarch64-apple-darwin"
      sha256 "289c023f1be5811d9b2585418ba285b7b1f6724cd3f940aa18b2057e8eaddddb"
    end
    on_intel do
      url "https://github.com/kionowo/pimatika/releases/download/v#{version}/pimatika-cli-x86_64-apple-darwin"
      sha256 "c64e1a629fde23b6f78311d6e1f5fc56ea7978c6da38303e947f4ba4d56b2f0c"
    end
  end

  def install
    bin.install Dir["pimatika-cli-*"].first => "pimatika-cli"
  end

  test do
    assert_match "Sign and verify Pimatika permits", shell_output("#{bin}/pimatika-cli --help")
  end
end
