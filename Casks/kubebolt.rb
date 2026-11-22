cask "kubebolt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.7.2"
  sha256 arm:          "4abdb758a363b5bc5a08236fc8b48380f1fd85a633f45af9402f2e2e916dda70",
         intel:        "a139cc259ff0081b94034fb57ff587b632c0e930564da19babfd69692b8be92d",
         arm64_linux:  "38f5672d66d39ea0ae604174ea5c7cc65d9ea7984afc1710f87d1f209af2849c",
         x86_64_linux: "963edce7b556ba2f7617f425e7179112754dd811db93d8ef1cda72aab9123887"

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
