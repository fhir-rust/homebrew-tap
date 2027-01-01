class Fhir < Formula
  desc "Fake FHIR data on the command-line: resources and message Bundles"
  homepage "https://github.com/fhir-rust/fhir-rust"
  version "0.3.3"
  license any_of: [
    "MIT", "Apache-2.0", "BSD-3-Clause", "GPL-2.0-only", "GPL-3.0-only",
    "OGL-UK-3.0", "CC-BY-SA-4.0"
  ]

  bottle do
    root_url "https://github.com/fhir-rust/homebrew-tap/releases/download/fhir-0.3.3"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e4a11b777528b268f90ae8095440dcefad9f0bfff8169fd6501031fa7b604d28"
    sha256 cellar: :any_skip_relocation, big_sur:       "955b36fae61716a97053f87e0b9ee29734e942e9633b76e2fffdae7485284f54"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "11f18ffdee09c433b9fffaf561fe53234ac568f539463bbd011a14f288cac68a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c265ca88450d3812e16d36800473547fc339ad7a84fb56acc669fe91bcee933a"
  end

  on_macos do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.3.3/fhir-0.3.3-macos-arm64.tar.gz"
      sha256 "d58d3b8094921e619bca023cde847ebd02c0c6861773c7ad16b230780d99b326"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.3.3/fhir-0.3.3-macos-x86_64.tar.gz"
      sha256 "161fdc1355e1a61910a414b3d036bb6f9822d7d4dbfa72e6277c351636c9885b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.3.3/fhir-0.3.3-linux-arm64.tar.gz"
      sha256 "cd65ca7fc5a33cb7ac29f02018c8952b4c951d81a350a2d9126979129ae23371"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.3.3/fhir-0.3.3-linux-x86_64.tar.gz"
      sha256 "a047c1627ee1a6c7e008080c08aad182a1cc3cf3712ffe3ff2cac6e6d03c2b3a"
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
