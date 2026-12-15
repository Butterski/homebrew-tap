class Rayopdf < Formula
  desc "Convert PDF files to Markdown, JSON, chunks for retrieval, HTML and text"
  homepage "https://github.com/Butterski/rayopdf"
  version "1.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Butterski/rayopdf/releases/download/v#{version}/rayopdf-#{version}-macos-arm64.tar.gz"
      sha256 "ce4d6144d68200b2c274f14ef422750dfb5c8115e8731c711dfec90018108b56"
    end
    on_intel do
      url "https://github.com/Butterski/rayopdf/releases/download/v#{version}/rayopdf-#{version}-macos-x64.tar.gz"
      sha256 "e8e4d666fcc23f504151acf061f744593b5e8e3df9316966c48596fdc2fa3f7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Butterski/rayopdf/releases/download/v#{version}/rayopdf-#{version}-linux-arm64-static.tar.gz"
      sha256 "428ab153af85d21734c037fc59675e74f2f47e59df63a5b0b1f28ca886fc4671"
    end
    on_intel do
      url "https://github.com/Butterski/rayopdf/releases/download/v#{version}/rayopdf-#{version}-linux-x64-static.tar.gz"
      sha256 "22fbe92865456c140c5421afc479e9ad9987c3c135d6aa5907250f85806ef38e"
    end
  end

  def install
    bin.install "rayopdf"
    prefix.install "NOTICE", "third_party"
  end

  test do
    assert_equal "rayopdf #{version}", shell_output("#{bin}/rayopdf --version").strip
  end
end
