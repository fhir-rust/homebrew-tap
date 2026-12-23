class Fhir < Formula
  desc "Fake FHIR data on the command-line: resources and message Bundles"
  homepage "https://github.com/fhir-rust/fhir-rust"
  version "0.2.1"
  license any_of: [
    "MIT", "Apache-2.0", "BSD-3-Clause", "GPL-2.0-only", "GPL-3.0-only",
    "OGL-UK-3.0", "CC-BY-SA-4.0"
  ]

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
