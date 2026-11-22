cask "kubebolt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.7.1"
  sha256 arm:          "1d8cdcc0533ccdb0655104149c8a1a727abadfcc80692745c3d9fd7b1d61e998",
         intel:        "f12b4a174a861a6d03d1b347646d9380ef37946fe6c4b7c39b0bec2f89daec69",
         arm64_linux:  "49f199e543c3444ca63610f186be998479530c241bfd3d9f88576a1965292559",
         x86_64_linux: "02e6bc002f444505c3f036b119a6a24d8ce71733c03f9a664b3144ec13c6ab39"

  url "https://github.com/clm-cloud-solutions/kubebolt/releases/download/v#{version}/kubebolt-#{os}-#{arch}"
  name "KubeBolt"
  desc "Kubernetes operations platform: health, insights, operations, security, cost"
  homepage "https://github.com/clm-cloud-solutions/kubebolt"

  binary "kubebolt-#{os}-#{arch}", target: "kubebolt"

  # The macOS binary is not notarized: once Homebrew quarantines the download,
  # macOS would kill it on first run.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args:         ["-d", "com.apple.quarantine", "{{staged_path}}/kubebolt-darwin-{{arch}}"],
          must_succeed: false
    end
  end
end
