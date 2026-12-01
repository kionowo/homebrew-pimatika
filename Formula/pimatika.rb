class Pimatika < Formula
  desc "Deny-by-default egress judge for AI agents, from a signed permit"
  homepage "https://pimatika.dev"
  version "0.1.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/kionowo/pimatika/releases/download/v#{version}/pimatika-cli-aarch64-apple-darwin"
      sha256 "236627ac2b74c2475cdcf9de47cb681e77380fd43c1545f5636c2e5f44db39a8"
    end
    on_intel do
      url "https://github.com/kionowo/pimatika/releases/download/v#{version}/pimatika-cli-x86_64-apple-darwin"
      sha256 "485d377f74e6c55e4530173968af9adb461b345858645cb87fe976c7082587f1"
    end
  end

  def install
    bin.install Dir["pimatika-cli-*"].first => "pimatika-cli"
  end

  test do
    assert_match "Sign and verify Pimatika permits", shell_output("#{bin}/pimatika-cli --help")
  end
end
