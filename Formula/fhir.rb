class Fhir < Formula
  desc "Fake FHIR data on the command-line: resources and message Bundles"
  homepage "https://github.com/fhir-rust/fhir-rust"
  version "0.2.2"
  license any_of: [
    "MIT", "Apache-2.0", "BSD-3-Clause", "GPL-2.0-only", "GPL-3.0-only",
    "OGL-UK-3.0", "CC-BY-SA-4.0"
  ]

  bottle do
    root_url "https://github.com/fhir-rust/homebrew-tap/releases/download/fhir-0.2.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3d20286d52d1dc7651c9bf1fa15d4c2378ccd06d65fc361df52b6720e2e7c72a"
    sha256 cellar: :any_skip_relocation, big_sur:       "04da61d860000eb3bb772bf51dab6f25cf8c14b78da8bd1b127544809cecebbd"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "94d51917822f03e15c54aa99180db85465d8b9336c67f0f81570e85bf9da1904"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7e4335363fb234dabe87a0bb1f9f34058e09b9bce50f2cdcca0a5a0fd6658ba1"
  end

  on_macos do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.2/fhir-0.2.2-macos-arm64.tar.gz"
      sha256 "15c9ca663a274f17e617e3219fecaec05db8495f8c083bf2118fff3f34a5c9d5"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.2/fhir-0.2.2-macos-x86_64.tar.gz"
      sha256 "2eceec11ded96a4ca037af3ade26694f56785bac2c4fef67fd3e1cf7e21d2b6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.2/fhir-0.2.2-linux-arm64.tar.gz"
      sha256 "fb716a81b30a528014b1b25f7873f3a7924e21e904f8cda2e6bad84663345b7b"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.2/fhir-0.2.2-linux-x86_64.tar.gz"
      sha256 "3e9b3a4089b3593e7855b35ea886142ae7afb648f55a83b988f28c5aeae1afd3"
    end
  end

  def install
    bin.install "fhir"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fhir --version")
    assert_match '"resourceType":"Patient"',
                 shell_output("#{bin}/fhir fake -q -s 1 -f ndjson Patient")
  end
end
