class Fhir < Formula
  desc "Fake FHIR data on the command line: resources and message Bundles"
  homepage "https://github.com/fhir-rust/fhir-rust"
  url "https://static.crates.io/crates/fhir-cli/fhir-cli-0.2.0.crate"
  sha256 "bf2a4a1413b0397fc895f31fc6316a9371b8210d6ac4cbd9803a2464bc4fbd0d"
  license any_of: [
    "MIT", "Apache-2.0", "BSD-3-Clause", "GPL-2.0-only", "GPL-3.0-only",
    "OGL-UK-3.0", "CC-BY-SA-4.0"
  ]

  depends_on "rust" => :build

  def install
    # A .crate file is a gzipped tarball, which Homebrew may leave unopened.
    crate = "fhir-cli-#{version}.crate"
    if File.exist?(crate)
      system "tar", "xzf", crate
      cd("fhir-cli-#{version}") { system "cargo", "install", *std_cargo_args }
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fhir --version")
    assert_match '"resourceType":"Patient"',
                 shell_output("#{bin}/fhir fake -q -s 1 -f ndjson Patient")
  end
end
