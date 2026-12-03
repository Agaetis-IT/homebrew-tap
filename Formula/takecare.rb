# Written by hack/homebrew-formula.sh of Agaetis-IT/takecare-agents at each
# final release, from the release's signed checksums file: do not edit it
# here, the next release replaces it.
class Takecare < Formula
  desc "Set up and keep a TakeCare Agents install, the AIOps staff for Kubernetes"
  homepage "https://github.com/Agaetis-IT/takecare-agents"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.6.2/takecare-0.6.2-darwin-arm64.tar.gz"
      sha256 "955c8bd8769d80cd138d3dd5cd7fb7eddfc1d2b592ec6e66497b44905feb50a1"
    end
    on_intel do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.6.2/takecare-0.6.2-darwin-amd64.tar.gz"
      sha256 "04605c976bc15cf431104dbe3195ab17f88bc101b80cc35792895cd0f4ba186c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.6.2/takecare-0.6.2-linux-arm64.tar.gz"
      sha256 "1193f78b1c773e57a39df0f4dc9474ebb23734cd5a74d20fe736e62aeb983f7d"
    end
    on_intel do
      url "https://github.com/Agaetis-IT/takecare-agents/releases/download/v0.6.2/takecare-0.6.2-linux-amd64.tar.gz"
      sha256 "47871aa1e625ad8d1a41d76c233f7f2a34d84c4a07e1f6ff1dbe53c7edcc8328"
    end
  end

  def install
    bin.install "takecare"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_match "takecare v#{version}", shell_output("#{bin}/takecare version")
  end
end
