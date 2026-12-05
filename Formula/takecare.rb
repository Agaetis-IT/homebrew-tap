# Written by hack/homebrew-formula.sh of Agaetis-IT/takecare-agents at each
# final release, from the release's signed checksums file: do not edit it
# here, the next release replaces it.
class Takecare < Formula
  desc "Set up and keep a TakeCare Agents install, the AIOps staff for Kubernetes"
  homepage "https://github.com/Agaetis-IT/takecare-agents"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.7.0/takecare-0.7.0-darwin-arm64.tar.gz"
      sha256 "fe0ff248c92ecf7ba436f8b9e16ed62ccfd10d519b3bc73841c0440685e0d576"
    end
    on_intel do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.7.0/takecare-0.7.0-darwin-amd64.tar.gz"
      sha256 "42d22c5deb229692f1bda495b868f51bac64885c030d29a10dd0c297e98d9822"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.7.0/takecare-0.7.0-linux-arm64.tar.gz"
      sha256 "120d64bb447784d271f43ca5844a8f57725e71f2f3835cb05606d238857739e4"
    end
    on_intel do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.7.0/takecare-0.7.0-linux-amd64.tar.gz"
      sha256 "078f4608a05597fe52c5978d906a228bd39bceb21482dc1dd2a02d07cd42b462"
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
