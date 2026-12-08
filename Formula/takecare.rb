# Written by hack/homebrew-formula.sh of Agaetis-IT/takecare-agents at each
# final release, from the release's signed checksums file: do not edit it
# here, the next release replaces it.
class Takecare < Formula
  desc "Set up and keep a TakeCare Agents install, the AIOps staff for Kubernetes"
  homepage "https://github.com/Agaetis-IT/takecare-agents"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.8.0/takecare-0.8.0-darwin-arm64.tar.gz"
      sha256 "6718d26bac60d460e07e0e1fda323207564a5061bb954eac941e4fab6724b6fb"
    end
    on_intel do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.8.0/takecare-0.8.0-darwin-amd64.tar.gz"
      sha256 "d77f42cc0e14290abf9db5b04ba4ba3f568c7f75dbd977bba6434e3e2b36d064"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.8.0/takecare-0.8.0-linux-arm64.tar.gz"
      sha256 "ed2e6c0e81c27ca627c8bab56af2a4039d52e588dfb00b2ebf39b4340696e259"
    end
    on_intel do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.8.0/takecare-0.8.0-linux-amd64.tar.gz"
      sha256 "482598763b6b4500fdead549aee25af207013e71d82e27a149a5e7bbdfd80953"
    end
  end

  def install
    bin.install "takecare"
    generate_completions_from_executable(bin/"takecare", "completion")
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_match "takecare v#{version}", shell_output("#{bin}/takecare version")
  end
end
