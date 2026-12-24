class Fhir < Formula
  desc "Fake FHIR data on the command-line: resources and message Bundles"
  homepage "https://github.com/fhir-rust/fhir-rust"
  version "0.2.1"
  license any_of: [
    "MIT", "Apache-2.0", "BSD-3-Clause", "GPL-2.0-only", "GPL-3.0-only",
    "OGL-UK-3.0", "CC-BY-SA-4.0"
  ]

  bottle do
    root_url "https://github.com/fhir-rust/homebrew-tap/releases/download/fhir-0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "45854044b4a562ce883cef3144127d7b8e87afbf188bf2032eaab137a293f317"
    sha256 cellar: :any_skip_relocation, big_sur:       "f53024fc9292df8545e2691a50fe267651e9ecbf2fc2ca4a227b825e7e7aa6b6"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3a1a0cbb2f7983e1316fe82829deaff2e0342d6ab6b5931997dc7183b6c678bf"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e59e304f19fa626b7c359b48fd89521392b0aa7bf5e7174233f80bf213bd65e2"
  end

  on_macos do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.1/fhir-0.2.1-macos-arm64.tar.gz"
      sha256 "77ce9429b664102d5651e2d2131c6f406f0c8646ad6ac8a1c8596049da018c8c"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.1/fhir-0.2.1-macos-x86_64.tar.gz"
      sha256 "3c39e7e6417b67366bc68d85304877566db54c1848b33e4034080873acff5d51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.1/fhir-0.2.1-linux-arm64.tar.gz"
      sha256 "d6acf3dddbf0d085509bec591e713fa28708952c57c15774f90d6d5867208bd9"
    end
    on_intel do
      url "https://github.com/fhir-rust/fhir-rust/releases/download/fhir-cli-v0.2.1/fhir-0.2.1-linux-x86_64.tar.gz"
      sha256 "51b6e980651248c9ddef35362fd4e107bfa347aa3c999bafa55ec66e58b6ed9e"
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
