class Cttx < Formula
  desc "Kubernetes Context Manager"
  homepage "https://github.com/faustobranco/cttx"
  url "https://github.com/faustobranco/cttx/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "55960f7dce488e35365f568b47637f9202499d8fdab62772048b092e285d0514"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "."
    zsh_completion.install "completion/_cttx.zsh" => "_cttx"
  end

  def caveats
    <<~EOS
      Add to ~/.zshrc to enable context switching in the current shell:
        eval "$(command cttx --init)"
    EOS
  end

  test do
    system "#{bin}/cttx", "--version"
  end
end