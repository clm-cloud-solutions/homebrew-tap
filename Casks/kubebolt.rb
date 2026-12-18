cask "kubebolt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.9.0"
  sha256 arm:          "de41f88e35ce0628b3498fec75e5a70a40b6318a32406b35e3c6599629e73fb0",
         intel:        "84b3fe88c942e87d3b1fb5d77c34972c46e8355b285f5d112f7aed7fab2b7be9",
         arm64_linux:  "4351714eb957303aeeb32ed5380972f160d4ff059c036445de975101c1675ef3",
         x86_64_linux: "71127022ebc973a7ab68c17ac316a584e1c0fa4bb96cf91cffcaef2a388c622d"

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
